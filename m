From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/nix: move nix.nixPath into nix.settings.nix-path"
Date: Mon, 05 Oct 2026 13:03:24 +0000
Message-ID: <570480.c5995006694@nixpkgs.nixlore.dev>
In-Reply-To: <570480@nixpkgs.nixlore.dev>
References: <570480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570480#issuecomment-5995006694
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your change dropped actual Nix path entries, e.g. `NIX_PATH=a=x:b=y:c=z` can lead to `a` being dropped in `builtins.nixPath`.

The bar for revert is breaking actual users in production, we can discuss it again.
I will fix upstream when we will migrate to a new setting format, as you can read at the end of the issue.
