From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, appimageTools: support finalAttrs
Date: Sun, 28 Jun 2026 15:31:39 +0000
Message-ID: <498806.rc3488109093@nixpkgs.nixlore.dev>
In-Reply-To: <498806.rc3487601658@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev> <498806.rc3487601658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806#discussion_r3488109093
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

(assume you are checked out this PR) lets use zoom as an example

```nix
$ NIXPKGS_ALLOW_UNFREE=1 nix repl -f . --impure

# so the easy override would happen
nix-repl> :p (zoom-us.overrideAttrs (p: { extraInstallCommands = p.extraInstallCommands + "bruh"; })).extraInstallCommands
cp -Rt $out/ /nix/store/848zcq64hxbqlfhjajj55svdlhqvrzbq-zoom-7.0.5.3034/share
substituteInPlace \
    $out/share/applications/Zoom.desktop \
    --replace-fail Exec={/usr/bin/,}zoom

# Backwards compatibility: we also call it zoom-us
ln -s $out/bin/{zoom,zoom-us}
bruh

# but the actual build will not have the overridden content
nix-repl> :p (zoom-us.overrideAttrs (p: { extraInstallCommands = p.extraInstallCommands + "bruh"; })).buildCommand
mkdir -p $out/bin
ln -s /nix/store/6skzhkf7ixzqj3z6p121bl00h7827k7s-zoom-7.0.5.3034-bwrap $out/bin/zoom

cp -Rt $out/ /nix/store/848zcq64hxbqlfhjajj55svdlhqvrzbq-zoom-7.0.5.3034/share
substituteInPlace \
    $out/share/applications/Zoom.desktop \
    --replace-fail Exec={/usr/bin/,}zoom

# Backwards compatibility: we also call it zoom-us
ln -s $out/bin/{zoom,zoom-us}

```

to fix this you would need to add:

```patch
diff --git i/pkgs/build-support/build-fhsenv-bubblewrap/default.nix w/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index 77a6acf5c4a5..46681fac7b14 100644
--- i/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ w/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -344,7 +344,7 @@ lib.extendMkDerivation {
         mkdir -p $out/bin
         ln -s ${bin} $out/bin/${executableName}

-        ${extraInstallCommands}
+        ${finalAttrs.extraInstallCommands}
       '';

       passAsFile = [ "buildCommand" ];
```

about the makeOverridable comment, even though currently there's no direct buildFHSEnv packages (all of the fhs packages are invoked under callPackage), downstream users might directly invoke buildFHSEnv and want to override arguments somewhere

for example (still in your checkout)

```nix
# you can't override args
nix-repl> (buildFHSEnv { }) ? override
false
```

to fix this you need (the formatting is wrong)

```patch
diff --git i/pkgs/build-support/build-fhsenv-bubblewrap/default.nix w/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index 77a6acf5c4a5..7b909036d1dd 100644
--- i/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ w/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -19,6 +19,7 @@
 # If you need `pname` or `version` specifically, use `args` instead:
 # e.g. `args.pname or ...`.

+lib.makeOverridable (
 lib.extendMkDerivation {
   constructDrv = stdenvNoCC.mkDerivation;
   excludeDrvArgNames = [
@@ -372,4 +373,4 @@ lib.extendMkDerivation {
       }
       // meta;
     };
-}
+})
```

and you'll get:

```nix
nix-repl> (buildFHSEnv { }) ? override
true
nix-repl> lib.attrNames (lib.functionArgs (buildFHSEnv { }).override)
[
  "chdirToPwd"
  "dieWithParent"
  "executableName"
  "extraBwrapArgs"
  "extraInstallCommands"
  "extraPreBwrapCmds"
  "meta"
  "name"
  "passthru"
  "pname"
  "privateTmp"
  "runScript"
  "unshareCgroup"
  "unshareIpc"
  "unshareNet"
  "unsharePid"
  "unshareUser"
  "unshareUts"
  "version"
]
```
