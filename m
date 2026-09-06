From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich < 3.0.3 Shared Album Editor Ownership Takeover via updateUser
Date: Sun, 06 Sep 2026 09:43:48 +0000
Message-ID: <544172.c5558405243@nixpkgs.nixlore.dev>
In-Reply-To: <544172@nixpkgs.nixlore.dev>
References: <544172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544172#issuecomment-5558405243
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thomasdezeeuw you can choose to run just Immich from the unstable channel.
Depending on how your configuration is set up there are multiple ways.

This is how you would do it for a Flake-based setup:

1. Add `github:NixOS/nixpkgs/nixos-unstable` as a new input (I'll assume it's called `nixpkgs-unstable`)
2. Somehow pass this input to your NixOS configuration (most people pass all flake inputs using specialArgs)
3. Set the unstable package
   ```nix
   { inputs, pkgs, ... }: {
     services.immich.package = inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.immich;
   }
   ```
5. (optional) Use Immich module from unstable as well (at the time of writing, they are almost identical)
   ```nix
   { inputs, ... }: {
     disabledModules = [ "services/web-apps/immich.nix" ];
     imports = [ "${inputs.nixpkgs-unstable}/nixos/modules/services/web-apps/immich.nix" ];
   }
   ```
