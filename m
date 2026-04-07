From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Tue, 07 Apr 2026 08:48:30 +0000
Message-ID: <506150.r4066848214@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#pullrequestreview-4066848214
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @yzhou216. I've implemented the changes, significantly simplifying the code along the way, and squashed my commits.

  Diff from current revision to previous```diff
    diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
    index 59684b341553..1910a04cb17c 100644
    --- a/pkgs/by-name/mp/mpm/package.nix
    +++ b/pkgs/by-name/mp/mpm/package.nix
    @@ -2,6 +2,8 @@
       stdenvNoCC,
       fetchurl,
       lib,
    +  runCommand,
    +  testers,
       versionCheckHook,
       buildFHSEnv ? null,
       pam ? null,
    @@ -11,6 +13,7 @@ let
       pname = "mpm";
       version = "2026.3";
       system = stdenvNoCC.hostPlatform.system;
    +  is_glnxa64 = system == "x86_64-linux";
     
       platformInfo =
         {
    @@ -54,23 +57,44 @@ let
           mainProgram = "mpm";
         };
       };
    +  addChecksAndTests =
    +    base:
    +    let
    +      result = base.overrideAttrs (finalAttrs: {
    +        doInstallCheck = true;
    +        nativeInstallCheckInputs = [ versionCheckHook ];
    +        versionCheckProgram = "${placeholder "out"}/bin/${pname}";
    +        versionCheckProgramArg = "--version";
    +        passthru = (finalAttrs.passthru or { }) // {
    +          tests = {
    +            help = runCommand "mpm-test-help" { nativeBuildInputs = [ result ]; } ''
    +              mpm --help
    +              touch $out
    +            '';
     
    -  finalPackage =
    -    if system == "x86_64-linux" then
    -      buildFHSEnv {
    -        inherit pname version;
    -        inherit (deriv) meta;
    -        passthru.unwrapped = deriv;
    -        targetPkgs = pkgs: [
    -          pam
    -          zlib
    -        ];
    -        runScript = lib.getExe deriv;
    -      }
    -    else
    -      deriv;
    +            version = testers.testVersion {
    +              command = "mpm --version";
    +              package = result;
    +              version = "MATLAB Package Manager ${result.version} (${platformInfo.platform})";
    +            };
    +          };
    +        };
    +      });
    +    in
    +    result;
     in
    -finalPackage.overrideAttrs {
    -  doInstallCheck = true;
    -  nativeInstallCheckInputs = [ versionCheckHook ];
    -}
    +addChecksAndTests (
    +  if !is_glnxa64 then
    +    deriv
    +  else
    +    buildFHSEnv {
    +      inherit pname version;
    +      inherit (deriv) meta;
    +      passthru.unwrapped = deriv;
    +      targetPkgs = pkgs: [
    +        pam
    +        zlib
    +      ];
    +      runScript = lib.getExe deriv;
    +    }
    +)
    ```
