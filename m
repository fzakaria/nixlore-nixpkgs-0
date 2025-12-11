From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicep: 0.36.177 -> 0.39.26
Date: Thu, 11 Dec 2025 14:05:53 +0000
Message-ID: <469509.rc2610721986@nixpkgs.nixlore.dev>
In-Reply-To: <469509.rc2605320864@nixpkgs.nixlore.dev>
References: <469509@nixpkgs.nixlore.dev> <469509.rc2605320864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469509#discussion_r2610721986
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bicep/package.nix b/pkgs/by-name/bi/bicep/package.nix
> @@ -43,9 +41,11 @@ buildDotnetModule rec {
> [...]
>    nativeBuildInputs = [ jq ];
>  
> -  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64); # mono is not available on aarch64-darwin
> +  doCheck = true;
>  
> -  nativeCheckInputs = [ mono ];
> +  preCheck = ''
> +    export DOTNET_ROOT="${dotnet-runtime}/share/dotnet"

I think I figured it out.  It's because it's trying to use the apphost to run the tests, and apphost is usually patched in `dotnetFixupPhase` to find DOTNET_ROOT.

This seems to fix it:
```
diff --git a/pkgs/by-name/bi/bicep/package.nix b/pkgs/by-name/bi/bicep/package.nix
index 9752e4bb5b91..c3a9ee1dbbb4 100644
--- a/pkgs/by-name/bi/bicep/package.nix
+++ b/pkgs/by-name/bi/bicep/package.nix
@@ -43,9 +43,7 @@ buildDotnetModule rec {
 
   doCheck = true;
 
-  preCheck = ''
-    export DOTNET_ROOT="${dotnet-runtime}/share/dotnet"
-  '';
+  dotnetTestFlags = "-p:UseAppHost=false";
 
   testProjectFile = "src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj";
 ```
It's not really a bad idea to set DOTNET_ROOT in the build environment.  Maybe we should do that globally.

It looks like `pre-commit` might be dealing with the same problem:
```
    + lib.optionalString (!i686Linux) ''
      # Resolve `.NET location: Not found` errors for dotnet tests
      export DOTNET_ROOT="${dotnet-sdk}/share/dotnet"
    ''
```
And `everest` too:
```
  postPatch = ''
    # MonoMod.ILHelpers.Patcher complains at build phase: You must install .NET to run this application.
    sed -i 's|<Exec Command="&quot;|<Exec Command="DOTNET_ROOT=${dotnetCorePackages.runtime_9_0}/share/dotnet \&quot;|' external/MonoMod/tools/Common.IL.targets
```
