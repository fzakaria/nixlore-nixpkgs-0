From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/eval-config: move pkgsModule into baseModules
Date: Sat, 02 Aug 2025 13:17:08 +0000
Message-ID: <430356.c3146496838@nixpkgs.nixlore.dev>
In-Reply-To: <430356@nixpkgs.nixlore.dev>
References: <430356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430356#issuecomment-3146496838
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People cannot really use those entry points:

- `<nixpkgs/nixos/lib>` doesn't provide the same `_module.args`. (and other things added only in eval-config.nix)
- `lib.nixos` in the flake extends `./nixos/lib/eval-config.nix`

I guess setting `_module.check = false; ` in nixosOptionsDocs could probably potentially be another valid fix.

This is potentially a breaking change. This could break people, that have custom base-modules and depend on the pkgsModule.
