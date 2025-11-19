From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: image/repart: support overriding system.build.image
Date: Wed, 19 Nov 2025 17:27:24 +0000
Message-ID: <463249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463249
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

My use-case is that I'd like to add pretty arbitrary post-processing for images built with our `systemd-repart` module.
Some providers & platforms require specific disk image formats and/or a specific naming scheme (e.g. Google Cloud Compute or Proxmox).

Something like `system.build.image.overrideAttrs { postInstall = "qemu-img ..."; }` would do, but I'd like to have the result end up in `system.build.image` (for a stable API and integration with e.g. `nixos-rebuild build-image`).

A naive `system.build.image = system.build.image.overrideAttrs { postInstall = "qemu-img ..."; }` would of course recurse infinitely, but the only other solution I could up with was to vendor quite a big chunk from `repart.nix`, see below.

Now we would probably like to avoid adding a new string-y interface, such as `postProcess` or so, to the module API.

A somewhat simple alternative might just be to expose a second, possible read-only, attribute with the same value as `system.build.image`. i.e. `repartImage`, `originalImage` or such. This would allow sneaking in an override(Attrs) without running into infinite recursion without much other impact?

What do you think?

Full example with huge vendored expression for very small postInstall override
```
      system.build.image = lib.mkForce (
        let
          cfg = config.image.repart;
          mkfsOptionsToEnv =
            opts:
            lib.mapAttrs' (fsType: options: {
              name = "SYSTEMD_REPART_MKFS_OPTIONS_${lib.toUpper fsType}";
              value = builtins.concatStringsSep " " options;
            }) opts;

          fileSystems = lib.filter (f: f != null) (
            lib.mapAttrsToList (_n: v: v.repartConfig.Format or null) cfg.partitions
          );

          format = pkgs.formats.ini { listsAsDuplicateKeys = true; };

          definitionsDirectory = utils.systemdUtils.lib.definitions "repart.d" format (
            lib.mapAttrs (_n: v: { Partition = v.repartConfig; }) cfg.finalPartitions
          );

          mkfsEnv = mkfsOptionsToEnv cfg.mkfsOptions;
          val = pkgs.callPackage ../image/repart-image.nix {
            systemd = cfg.package;
            inherit (config.image) baseName;
            inherit (cfg)
              name
              version
              compression
              split
              seed
              sectorSize
              finalPartitions
              ;
            inherit fileSystems definitionsDirectory mkfsEnv;
          };
        in
        lib.asserts.checkAssertWarn cfg.assertions cfg.warnings (
          val.overrideAttrs (old: {
            postInstall = ''
              mv $out/${old.name}.raw disk.raw
              tar -Sczf $out/${old.name}.tar.gz disk.raw
            '';
          })
        )
      );

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463249
