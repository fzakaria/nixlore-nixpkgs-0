From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/firmware: remove restrictive hardware.enableAllFirmware assertion
Date: Mon, 08 Sep 2025 18:56:11 +0000
Message-ID: <441240.c3267523550@nixpkgs.nixlore.dev>
In-Reply-To: <441240@nixpkgs.nixlore.dev>
References: <441240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441240#issuecomment-3267523550
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please add a snippet to the description of `options.hardware.enableAllFirmware` that explicitly mentions needing to configure Nixpkgs to accept unfree packages. This would help reduce the confusion for users who encounter a random evaluation failure on the firmware derivations.

This is addressed by [commit 3c0b11480e4a ("nixos/firmware: mention enableAllFirmware including unfree packages")](https://github.com/NixOS/nixpkgs/pull/441240/commits/3c0b11480e4acdef6dcd475953cdd680f4d7a9ec).

The "random" evaluation failure is the following detailed and instructive one that already explains everything users need to know:

```
error: Package ‘broadcom-bt-firmware-12.0.1.1012’ in /nix/store/6wpzhvnb026lab4b2pzph2qlql4zwasa-source/pkgs/by-name/br/broadcom-bt-firmware/package.nix:46 has an unfree license (‘unfree’), refusing to evaluate.

a) To temporarily allow unfree packages, you can use an environment variable
   for a single invocation of the nix tools.

     $ export NIXPKGS_ALLOW_UNFREE=1

   Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
         then pass `--impure` in order to allow use of environment variables.

b) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

Alternatively you can configure a predicate to allow specific packages:
  { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
      "broadcom-bt-firmware"
    ];
  }

c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.
```

Admittedly, all unfree package errors are not accumulated into one error message, although this is the case for all Nix evaluation errors.

> Could we also alternatively just accept either allowUnfree _or_ allowUnfreePredicate? Can the latter even be seen through `pkgs.config`??

I suppose you mean something like:

```diff
diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
index 152b750edd08..d220e6d75996 100644
--- a/nixos/modules/hardware/all-firmware.nix
+++ b/nixos/modules/hardware/all-firmware.nix
@@ -76,7 +76,9 @@ in
     (lib.mkIf cfg.enableAllFirmware {
       assertions = [
         {
-          assertion = cfg.enableAllFirmware -> pkgs.config.allowUnfree;
+          assertion =
+            cfg.enableAllFirmware
+            -> (pkgs.config.allowUnfree || builtins.all pkgs.config.allowUnfreePredicate unfreePackages);
           message = ''
             the list of hardware.enableAllFirmware contains non-redistributable licensed firmware files.
               This requires nixpkgs.config.allowUnfree to be true.
```

This was my initial thought, but I did not implement this because it makes the implementation significantly more complicated just to keep a custom error message that is less detailed than Nix's error message.
