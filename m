From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.ICU: avoid conflicts with the system libicucore
Date: Sat, 11 Apr 2026 18:39:44 +0000
Message-ID: <506470.c4229967697@nixpkgs.nixlore.dev>
In-Reply-To: <506470@nixpkgs.nixlore.dev>
References: <506470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506470#issuecomment-4229967697
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> .NET links against `libicucore`.

It doesn’t:
```
shion:~
❭ otool -L /nix/store/1iv2myxa1267nr83pdgrlhc403zk2jak-dotnet-sdk-wrapped-10.0.201/bin/dotnet
/nix/store/1iv2myxa1267nr83pdgrlhc403zk2jak-dotnet-sdk-wrapped-10.0.201/bin/dotnet:
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1345.100.2)
	/usr/lib/libc++.1.dylib (compatibility version 1.0.0, current version 2000.63.0)
```
I believe that what we’re seeing is related to hacking around `dlopen`/`dlsym` issues. I’m hesitant to break compatibility with the ICU C++ ABI when the two‐level namespaces should be protecting us from issues here, without understanding why.

Here’s what I was able to find:

https://github.com/dotnet/dotnet/blob/v10.0.105/src/runtime/src/native/libs/System.Globalization.Native/CMakeLists.txt#L37-L39 – sets `U_DISABLE_RENAMING` explicitly, which is the default before this PR anyway, but potentially we could simply patch that define out. We patch the path to point to `darwin.ICU`.

The entry point for loading ICU seems to be https://github.com/dotnet/dotnet/blob/v10.0.105/src/runtime/src/libraries/System.Private.CoreLib/src/System/Globalization/GlobalizationMode.Unix.cs#L16.

If `TryGetStringValue("System.Globalization.AppLocalIcu", "DOTNET_SYSTEM_GLOBALIZATION_APPLOCALICU", out value)` – which isn’t the case for us by default:
1. It calls into `LoadAppLocalIcu` from https://github.com/dotnet/dotnet/blob/v10.0.105/src/runtime/src/libraries/System.Private.CoreLib/src/System/Globalization/GlobalizationMode.cs#L63.
2. That calls into `LoadAppLocalIcuCore` from https://github.com/dotnet/dotnet/blob/v10.0.105/src/runtime/src/libraries/System.Private.CoreLib/src/System/Globalization/GlobalizationMode.Unix.cs#L58.
3. Then it fails, `Failed to load app-local ICU: libicuuc.1.dylib`.

Otherwise:
1. It calls into `LoadICU` from https://github.com/dotnet/dotnet/blob/v10.0.105/src/runtime/src/libraries/System.Private.CoreLib/src/System/Globalization/GlobalizationMode.LoadICU.Unix.cs#L8.
2. That calls into a native code shim from https://github.com/dotnet/dotnet/blob/v10.0.105/src/runtime/src/libraries/Common/src/Interop/Interop.ICU.cs#L12-L13.
3. That calls into `GlobalizationNative_LoadICU` from https://github.com/dotnet/dotnet/blob/v10.0.105/src/runtime/src/native/libs/System.Globalization.Native/pal_icushim.c#L449.
4. That calls into `FindICULibs` from https://github.com/dotnet/dotnet/blob/v10.0.105/src/runtime/src/native/libs/System.Globalization.Native/pal_icushim.c#L178.
5. That does `dlopen(OSX_ICU_LIBRARY_PATH, RTLD_LAZY)`, which is why we see `dyld[51028]: dlopen("/nix/store/m4shnwvwfcqkvj9r816f23pd1d05nl2i-ICU-76104.4/lib/libicucore.dylib", 0x00000001)` with `DYLD_PRINT_APIS=1`.

Then, for each symbol it expects, it does https://github.com/dotnet/dotnet/blob/36afe73557f5f93cd7bc827cb644a3ff018eca0b/src/runtime/src/native/libs/System.Globalization.Native/pal_icushim.c#L52-L56.

Okay, so the backtrace where things goes wrong looks like this:
```
    frame #6: 0x000000018deecef0 libicucore.A.dylib`icu::number::NumberFormatterSettings<icu::number::UnlocalizedNumberFormatter>::macros(icu::number::impl::MacroProps&&) && + 108
    frame #7: 0x00000001669a2ebc libicui18n.76.1.dylib`icu::number::impl::NumberPropertyMapper::create(icu::number::impl::DecimalFormatProperties const&, icu::DecimalFormatSymbols const&, icu::number::impl::DecimalFormatWarehouse&, icu::number::impl::DecimalFormatProperties&, UErrorCode&) + 128
```
And the symbol where it jumps into the system `libicucore.A.dylib` is weak, and doesn’t have an associated library name:
```
shion:~
❭ nm -m result/lib/libicui18n.76.1.dylib | rg 'NumberFormatterSettings.*macros'
0000000000109ce0 (__TEXT,__text) weak external __ZNKR3icu6number23NumberFormatterSettingsINS0_24LocalizedNumberFormatterEE6macrosEONS0_4impl10MacroPropsE
0000000000109abc (__TEXT,__text) weak external __ZNKR3icu6number23NumberFormatterSettingsINS0_24LocalizedNumberFormatterEE6macrosERKNS0_4impl10MacroPropsE
0000000000108054 (__TEXT,__text) weak external __ZNKR3icu6number23NumberFormatterSettingsINS0_26UnlocalizedNumberFormatterEE6macrosEONS0_4impl10MacroPropsE
0000000000107e00 (__TEXT,__text) weak external __ZNKR3icu6number23NumberFormatterSettingsINS0_26UnlocalizedNumberFormatterEE6macrosERKNS0_4impl10MacroPropsE
0000000000109e10 (__TEXT,__text) weak external __ZNO3icu6number23NumberFormatterSettingsINS0_24LocalizedNumberFormatterEE6macrosEONS0_4impl10MacroPropsE
0000000000109c00 (__TEXT,__text) weak external __ZNO3icu6number23NumberFormatterSettingsINS0_24LocalizedNumberFormatterEE6macrosERKNS0_4impl10MacroPropsE
0000000000108114 (__TEXT,__text) weak external __ZNO3icu6number23NumberFormatterSettingsINS0_26UnlocalizedNumberFormatterEE6macrosEONS0_4impl10MacroPropsE
0000000000107ee0 (__TEXT,__text) weak external __ZNO3icu6number23NumberFormatterSettingsINS0_26UnlocalizedNumberFormatterEE6macrosERKNS0_4impl10MacroPropsE
```
…which is presumably why it picks up the system one. in particular, symbols from `NumberFormatterSettings` and `NumberRangeFormatterSettings` are the *only* such weak externals in the library, other than a few undefined symbols with a proper library reference of `libc++`.

That’s presumably because they’re part of explicit template instantiations: https://github.com/apple-oss-distributions/ICU/blob/ICU-76104.4/icu/icu4c/source/i18n/number_skeletons.cpp#L1795-L1800.

Notably, with Apple’s `libicucore.A.dylib`, the symbols are attributed directly to that library; with ours, it’s to the constituent libraries. Presumably this is because we do this:

https://github.com/NixOS/nixpkgs/blob/5d428d54b5d84468a946a527c99103b1bce215de/pkgs/os-specific/darwin/by-name/ic/ICU/package.nix#L170-L194

rather than what Apple does, which links the object files directly into the library: https://github.com/apple-oss-distributions/ICU/blob/ICU-76104.4/makefile#L591-L600.

I’m wondering if doing that might not fix the weak internal references here. Is there a reason we don’t use the Apple‐upstream logic here? Given that the point of `darwin.ICU` is to be compatible with Apple’s build, and Apple’s build doesn’t include split libraries, it seems like we should want to actually match the format of their library, especially if the whole issue here might be caused by us diverging from it.

Otherwise… I think the root cause is that the lines in ICU that explicitly instantiate the templates should have `U_I18N_API` visibility declarations attached to them. I *believe* that if we did that, we wouldn’t get the weak symbols in the output. The linker flag `-no_weak_exports` will bail out if symbols like this exist to ensure it doesn’t happen again. This is probably my preferred solution overall because it seems like a fix for an oversight that could reasonably be upstreamed to ICU.

Another option would be to `RTLD_LOCAL` the `dlopen` in .NET, I think.

FWIW, if we *do* change the ABI of `darwin.ICU`, then at that point we should probably just hide the C++ API – given `#warning Do not set U_SHOW_CPLUSPLUS_API for code that ships with the OS, it is only for local tools.` – and I wonder if we really need Apple’s build at all at that point, or if .NET would be perfectly happy with a `libicucore.A.dylib` that merges our normal ICU packaging’s libraries. (But I forget the history there.) We should probably stop using it in the `bun` binary package, either way.

Sorry for the somewhat stream‐of‐consciousness comment, I wanted to give this issue a proper deep dive but don’t have the time to edit this properly.

Ultimately, this seems different to libc++ because that stuff explicitly needs to interoperate. If we have to worry about symbols used internally within Apple system frameworks clashing with stuff we define in our libraries, we’re super doomed. It seems like this is a very specific set of circumstances causing the issue here and we should probably try and avoid those circumstances, because otherwise we could end up in a place where we can’t even safely have our own libxml2 since it might clash with the one loaded by Foundation!

In particular there’s nothing C++‐specific about what’s happening here other than that Clang happens to emit explicit C++ template instantiations as weak symbols.
