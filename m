From: "Q00" <Q00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros-ai: init at 0.51.1
Date: Mon, 10 Aug 2026 15:13:23 +0000
Message-ID: <551171.c5242191212@nixpkgs.nixlore.dev>
In-Reply-To: <551171@nixpkgs.nixlore.dev>
References: <551171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551171#issuecomment-5242191212
X-GitHub-Login: Q00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the `nixpkgs-vet` failure: `__structuredAttrs = true;` is now set.

The check was explicit about it, which I appreciated:

> Attribute `pkgs.ouroboros-ai` is a new package with `__structuredAttrs` unset or set to `false`. Please enable `__structuredAttrs = true;` in pkgs/by-name/ou/ouroboros-ai/package.nix.

I rebuilt with the change rather than assuming it was inert. Same container as before: `nix-build` succeeds, and `$out/bin/ouroboros --version` still prints `Ouroboros version 0.51.1`.

Everything else in the earlier run passed. Sorry for the round trip; I had read the by-name conventions but missed this requirement for new packages.
