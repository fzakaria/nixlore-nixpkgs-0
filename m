From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Sun, 21 Jun 2026 20:47:53 +0000
Message-ID: <442904.rc3449042382@nixpkgs.nixlore.dev>
In-Reply-To: <442904.rc3408437928@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.rc3408437928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r3449042382
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,759 @@
> [...]
> +      example = "/run/secrets/portmaster-secrets.json";
> +      description = ''
> +        Sensitive global settings JSON file merged last into runtime
> +        {file}`config.json`, keeping secret values out of the Nix store.
> +      '';
> +    };
> +
> +    managedProfiles = mkOption {

I've solved that with these functions:
```nix
  mkPackageRegex =
    package:
    {
      base ? null,
      root ? "bin",
      name ? package.meta.mainProgram,
      wrapped ? true,
      strictHead ? true,
      strictLast ? true,
    }:
    lib.concatStrings [
      (if strictHead then "^" else ".*")
      builtins.storeDir
      (if base == null then "/[a-z0-9]{32}-${package.pname}-.+" else "/[a-z0-9]{32}-${base}")
      (if root == null then "" else "/${root}")
      (if name == null then "/" else "/${if wrapped then ".?${name}(-wrapped)?" else name}")
      (if strictLast then "$" else ".*")
    ];

  mkPackageProfile =
    package:
    {
      type ? "path",
      options ? { },
    }:
    {
      inherit type;
      operation = "regex";
      value = lib.mkPackageRegex package options;
    };
```
and then I can create configuration profiles like this:
```nix
      Nmap = {
        identity.fingerprints = [ (lib.mkPackageProfile pkgs.nmap { options.name = "nmap"; }) ];
        settings.filter.defaultAction = "permit";
      };
      Go = {
        identity.fingerprints = [ (lib.mkPackageProfile pkgs.go { options.root = "share/go/bin"; }) ];
        settings.filter.endpoints = [
          "+ .golang.org"
          "+ storage.googleapis.com"
        ];
      };
      Rust = {
        identity.fingerprints = [
          (lib.mkPackageProfile pkgs.cargo { })
          {
            type = "cmdline";
            operation = "regex";
            value = ".*/nix/store/.*-fetch-cargo-vendor-util-.*/bin/fetch-cargo-vendor-util.*";
          }
        ];
        settings.filter.endpoints = [ "+ .crates.io" ];
      };
      Wireshark = {
        identity.fingerprints = [
          (lib.mkPackageProfile config.programs.wireshark.package {
            options = {
              root = "libexec/wireshark/extcap";
              name = null;
              strictLast = false;
            };
          })
        ];
        settings.filter = {
          endpoints = [ "+ localhost" ];
          serviceEndpoints = [ "+ localhost" ];
        };
      };
      Terraform = {
        identity.fingerprints = [
          (lib.mkPackageProfile pkgs.opentofu { })
          (lib.mkPackageProfile pkgs.terraform { })
        ];
        settings.filter.defaultAction = "permit";
      };
      MPD = {
        identity.fingerprints = [
          (lib.mkPackageProfile config.hm.programs.inori.package { })
          (lib.mkPackageProfile config.hm.programs.ncmpcpp.package { })
          (lib.mkPackageProfile config.hm.services.mpd-mpris.package { })
          (lib.mkPackageProfile config.hm.services.mpd.package { })
          (lib.mkPackageProfile pkgs.mpc { })
          (lib.mkPackageProfile pkgs.plattenalbum {
            type = "cmdline";
            options.strictHead = false;
          })
        ];
        settings.filter = {
          defaultAction = "block";
          endpoints = [ "+ localhost tcp/6600" ];
          serviceEndpoints = [ "+ localhost tcp/6600" ];
        };
      };
```
