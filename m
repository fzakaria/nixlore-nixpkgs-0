From: "code-instable" <code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: floorp-unwrapped
Date: Sun, 31 Aug 2025 09:44:37 +0000
Message-ID: <438494.c3239979462@nixpkgs.nixlore.dev>
In-Reply-To: <438494@nixpkgs.nixlore.dev>
References: <438494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438494#issuecomment-3239979462
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What bugs me is that building from a nixpkgs revision which was successfully built on hydra does not even work 🤔
neither [this build](https://hydra.nixos.org/build/306015502) or [this one](https://hydra.nixos.org/build/305283052#tabs-summary) compile. They yield the same error message.
Is this related to nix-darwin then ?


```
       > /nix/store/r3784pacghiklpn9vcv23cdrvk9jcs33-clang-wrapper-20.1.8/bin/clang++ -isysroot /nix/store/qvbwadc5f7akpzaf3psd41wjl5jq8333-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.sdk -mmacosx-version-min=11.3 -stdlib=libc++ -o ratectrl_rtc.o -c  -I/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/objdir/dist/stl_wrappers -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -DNDEBUG=1 -DTRIMMED=1 -DMOZ_HAS_MOZGLUE -I/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/media/libaom -I/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/objdir/media/libaom -I/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/media/libaom/config/mac/arm64 -I/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/media/libaom/config -I/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/third_party/aom -I/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/objdir/dist/include -I/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/objdir/dist/include/nspr -I/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/objdir/dist/include/nss -DMOZILLA_CLIENT -include /private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/objdir/mozilla-config.h -fno-rtti -pthread -fno-sized-deallocation -fno-aligned-new -ffunction-sections -fdata-sections -fno-math-errno -fno-exceptions -fno-exceptions -fPIC -gdwarf-4 -O3 -fno-omit-frame-pointer -funwind-tables -Wall -Wbitfield-enum-conversion -Wempty-body -Wformat-type-confusion -Wignored-qualifiers -Wpointer-arith -Wshadow-field-in-constructor-modified -Wsign-compare -Wtautological-constant-in-range-compare -Wtype-limits -Wno-error=tautological-type-limit-compare -Wunreachable-code -Wunreachable-code-return -Wunused-but-set-parameter -Wno-invalid-offsetof -Wclass-varargs -Wempty-init-stmt -Wfloat-overflow-conversion -Wfloat-zero-conversion -Wloop-analysis -Wno-range-loop-analysis -Wenum-compare-conditional -Wenum-float-conversion -Wno-deprecated-anon-enum-enum-conversion -Wno-deprecated-enum-enum-conversion -Wno-deprecated-this-capture -Wcomma -Wimplicit-fallthrough -Wduplicate-method-arg -Wduplicate-method-match -Wmissing-method-return-type -Wobjc-signed-char-bool -Wsemicolon-before-method-body -Wsuper-class-method-mismatch -Wstring-conversion -Wno-inline-new-delete -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wno-error=atomic-alignment -Wno-error=deprecated-builtins -Wformat -Wformat-security -Wno-psabi -Wthread-safety -Werror=unguarded-availability-new -Wno-error=builtin-macro-redefined -Wno-vla-cxx-extension -Wno-unknown-warning-option -fno-strict-aliasing -ffp-contract=off  -MD -MP -MF .deps/ratectrl_rtc.o.pp   /private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/third_party/aom/av1/ratectrl_rtc.cc
       > make[3]: Leaving directory '/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/objdir/media/libaom'
       > make[2]: Leaving directory '/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/objdir'
       > make[1]: *** [/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/config/recurse.mk:34: compile] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/objdir'
       > make: *** [/private/tmp/nix-build-floorp-unwrapped-11.30.0.drv-0/source/config/rules.mk:361: default] Error 2
```
