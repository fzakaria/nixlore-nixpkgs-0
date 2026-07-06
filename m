From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, appimageTools: support finalAttrs
Date: Mon, 06 Jul 2026 12:21:48 +0000
Message-ID: <498806.rc3528801405@nixpkgs.nixlore.dev>
In-Reply-To: <498806.rc3487601658@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev> <498806.rc3487601658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806#discussion_r3528801405
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -11,342 +11,345 @@
> [...]
> -    optionalString
> -    splitString
> -    ;
> -
> -  inherit (lib.attrsets) removeAttrs;
> +lib.extendMkDerivation {
> +  constructDrv = stdenv.mkDerivation;
> +  excludeDrvArgNames = [

good catch, i think the more idiomatic way is to do the following to the build fhs args (the diff does not include `makeOverridable`)

```patch
diff --git i/pkgs/build-support/build-fhsenv-bubblewrap/default.nix w/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index 77a6acf5c4a5..43d810b6b30b 100644
--- i/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ w/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -33,11 +33,9 @@ lib.extendMkDerivation {
       version ? throw "You must provide either `name` or `version`",
       name ? "${pname}-${version}",
       runScript ? "bash",
-      extraInstallCommands ? "",
       executableName ? args.pname or name,
       meta ? { },
       passthru ? { },
-      extraPreBwrapCmds ? "",
       extraBwrapArgs ? [ ],
       unshareUser ? false,
       unshareIpc ? false,
@@ -178,7 +176,7 @@ lib.extendMkDerivation {
           symlinks=()
           etc_ignored=()
 
-          ${extraPreBwrapCmds}
+          ${args.extraPreBwrapCmds or ""}
 
           # loop through all entries of root in the fhs environment, except its /etc.
           for i in ${fhsenv}/*; do
@@ -344,7 +342,7 @@ lib.extendMkDerivation {
         mkdir -p $out/bin
         ln -s ${bin} $out/bin/${executableName}
 
-        ${extraInstallCommands}
+        ${args.extraInstallCommands or ""}
       '';
 
       passAsFile = [ "buildCommand" ];
```
