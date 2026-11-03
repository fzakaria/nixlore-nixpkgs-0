From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lix: init buildMachines
Date: Tue, 03 Nov 2026 02:08:04 +0000
Message-ID: <537162.c6593581135@nixpkgs.nixlore.dev>
In-Reply-To: <537162@nixpkgs.nixlore.dev>
References: <537162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537162#issuecomment-6593581135
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using this, and setting `buildMachines` seems to conflict with the default `null` value in the nix module. So I had to work-around it by doing my own thing:
```nix
      nix.settings.builders =
        let
          format = pkgs.formats.toml { };
          configFile = format.generate "machines.toml" (
            lib.filterAttrsRecursive (_: v: v != null) config.lix.buildMachines
          );
        in
        lib.mkForce "@${configFile}";
```
https://github.com/RossSmyth/nixos/commit/ac316c6197f3f9c986b364eeb98c1e98a9c12a5b
