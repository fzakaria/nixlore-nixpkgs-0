From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: november 2026 releases
Date: Sat, 14 Nov 2026 14:50:00 +0000
Message-ID: <586420.c6879145440@nixpkgs.nixlore.dev>
In-Reply-To: <586420@nixpkgs.nixlore.dev>
References: <586420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586420#issuecomment-6879145440
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm just setting this back to draft because there's some serious breakage on darwin. The fork of sigtool we use (in dotnet/sigtool.nix) needs to be rebased, which shouldn't be too much work.

After rebasing sigtool on the latest release, I'm getting:

```
/private/tmp/nix-shell.Uqvm96/dotnet-11.0.100/repo-projects/Directory.Build.targets(666,5): error MSB3073: The command "codesign --sign - --force --preserve-metadata=entitlements,requirements,flags,runtime,launch-constraints,library-constraints --identifier "com.microsoft.dotnet.ilc" "/private/tmp/nix-shell.Uqvm96/dotnet-11.0.100/src/runtime/artifacts/bin/ILCompiler_publish/arm64/Release/native/ilc"" exited with code 1. [/private/tmp/nix-shell.Uqvm96/dotnet-11.0.100/src/runtime/src/coreclr/tools/aot/ILCompiler/ILCompiler_publish.csproj] [/private/tmp/nix-shell.Uqvm96/dotnet-11.0.100/repo-projects/runtime.proj]
```

because it doesn't support a bunch of the `preserve-metadata` flags that are being used now.

I'm not sure whether to actually implement the flags, or just patch the tool to silently ignore them.  I'll probably start with the later and see if anything breaks.
