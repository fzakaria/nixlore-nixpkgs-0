From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Wed, 18 Mar 2026 17:47:07 +0000
Message-ID: <493229.c4084444217@nixpkgs.nixlore.dev>
In-Reply-To: <493229@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#issuecomment-4084444217
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this about creating a tri-state (or enum) variable rather than using `if args.flake` etc.? Can you explain?

@rnhmjoj Yes, this is about creating a "tri-state"
- a flake buiding method, which uses flake interface, with `nixosConfigurations` output attribute
- a by-module building method, which uses `<nixpkgs/nixos>` to evaluate specified module (ex. `configuration.nix`)
- a by-attrset building method, which builds a specified system evaluation in similar way how nix-build builds a specified derivation through providing a file and attribute path
