From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraftServers: move to by-name
Date: Wed, 13 May 2026 12:18:53 +0000
Message-ID: <512168.c4440881604@nixpkgs.nixlore.dev>
In-Reply-To: <512168@nixpkgs.nixlore.dev>
References: <512168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512168#issuecomment-4440881604
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this worked

- moving the package.nix to a versions.nix.
  - no need to remove the `lib.recurseIntoAttrs`
- moving the pkgs/by-name/minecraftServers to pkgs/by-name/minecraft-server
  - as `minecraft-server` is an existing package the new `strictDeps` and `__structuredAttrs` are not required to be added.
- adding a package.nix with `{callPackage}: (callPackage ./versions.nix { }).vanilla`
  - remove the `minecraft-server = minecraftServers.vanilla;` in all-packages
  - set `minecraftServers = callPackage ../by-name/mi/minecraft-server/versions.nix { };`
