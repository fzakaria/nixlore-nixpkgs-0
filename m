From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Thu, 21 May 2026 11:21:34 +0000
Message-ID: <442904.c4507701017@nixpkgs.nixlore.dev>
In-Reply-To: <442904@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#issuecomment-4507701017
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated to v2.1.19. The flag issue should be fixed now.

Regarding @D4ndellion's concern/idea about app-profiles: The module now supports declarative per-app profiles through services.portmaster.managedProfiles. It uses Portmaster's profile import API (/api/v1/sync/profile/import?allowReplace). 

For the general/global settings, the module generates a JSON config and merges it into Portmaster's runtime config.json at service start (preStart). This is a bit of a hack, I let it generate the full config and write it before the daemon starts. Any keys that also exist in **manually-created config are overwritten**.  There's no clean way to do incremental config with Portmaster right now as far as I can tell (maybe someone can prove me wrong and I misunderstood something).

For managedProfiles, the module gets the fingerprints from the package for known apps. Profiles are imported through Portmaster's local API with an auto-generated admin API key, and since we pass allowReplace, subsequent NixOS rebuilds update profiles in place using stable fingerprint keys rather than creating duplicates.

Another limitation is Electron apps: Many of them are wrapped shell scripts rather than plain binaries, so their Nix store path is just the wrapper, not the actual executable. The package attribute links to the derivation but the fingerprint may point to the wrapper. I don't have a good solution for this yet and ideas would be welcome.

An example config would be:

```nix
services.portmaster = {
    enable = true;

    settings = {
      devmode = true;
      "core/log/level" = "warning";
      "dns/nameservers" = [
        "dot://dns.quad9.net?ip=9.9.9.9&name=Quad9&blockedif=empty"
        "dot://dns.quad9.net?ip=149.112.112.112&name=Quad9&blockedif=empty"
      ];
      "filter/blockLAN" = false;
      "spn/enable" = true;
    };

    managedProfiles = {
      librewolf = {
        name = "LibreWolf";
        package = pkgs.librewolf;
        settings = {
          spn.use = false;
          history.enable = false;
        };
      };

      brave = {
        name = "Brave";
        package = pkgs.brave;
        settings = {
          spn.use = false;
          history.enable = true;
        };
      };
    };
  };
```
