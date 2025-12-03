From: "mathmul" <mathmul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.librespeed-cli broken
Date: Wed, 03 Dec 2025 14:21:26 +0000
Message-ID: <467500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467500
X-GitHub-Login: mathmul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
➜  ~ git:(main) ✗ system_profiler SPHardwareDataType SPSoftwareDataType
Hardware:

    Hardware Overview:

      Model Name: MacBook Pro
      Model Identifier: Mac16,7
      Model Number: MX2Y3D/A
      Chip: Apple M4 Pro
      Total Number of Cores: 14 (10 performance and 4 efficiency)
      Memory: 48 GB
      System Firmware Version: 13822.1.2
      OS Loader Version: 11881.140.96
      Serial Number (system): <REDACTED>
      Hardware UUID: <REDACTED>
      Provisioning UDID: <REDACTED>
      Activation Lock Status: Enabled

Software:

    System Software Overview:

      System Version: macOS 15.7.1 (24G231)
      Kernel Version: Darwin 24.6.0
      Boot Volume: Macintosh HD
      Boot Mode: Normal
      Computer Name: <REDACTED>’s MacBook Pro
      User Name: <REDACTED> (<REDACTED>)
      Secure Virtual Memory: Enabled
      System Integrity Protection: Enabled
      Time since boot: 19 hours, 33 minutes

➜  ~ git:(main) ✗ nix --version              
nix (Determinate Nix 3.0.0) 2.26.3

➜  ~ git:(main) ✗ nix-shell -p librespeed-cli 
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/ibbb1fi5gm4f1d79xqadajzjazpmc484-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'buildInputs' of derivation 'shell'
         at /nix/store/ibbb1fi5gm4f1d79xqadajzjazpmc484-source/pkgs/stdenv/generic/make-derivation.nix:593:13:
          592|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          593|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          594|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘librespeed-cli-1.0.12’ in /nix/store/ibbb1fi5gm4f1d79xqadajzjazpmc484-source/pkgs/by-name/li/librespeed-cli/package.nix:29 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
```
If I can provide more information, let me know

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467500
