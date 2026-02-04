From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update references to `nixfmt-rfc-style` to `treefmt`
Date: Wed, 04 Feb 2026 11:52:32 +0000
Message-ID: <486664.rc2763622290@nixpkgs.nixlore.dev>
In-Reply-To: <486664.patch.2b115ef0cc14@nixpkgs.nixlore.dev>
References: <486664@nixpkgs.nixlore.dev> <486664.patch.2b115ef0cc14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486664#discussion_r2763622290
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/shell.nix b/pkgs/development/lisp-modules/shell.nix
> @@ -1,10 +1,10 @@
>  let
> -  pkgs = import ../../../. { };
> -  inherit (pkgs) mkShellNoCC sbcl nixfmt-rfc-style;
> +  inherit (import ../../../ci { }) pkgs fmt;

This is a semantic change: previously the shell pulled packages from the currently checked-out nixpkgs tree; now it uses the CI-pinned package set.

That has a clear upside — the shell benefits from Hydra-cached binaries and works reliably even on staging branches — with the trade-off that it's less convenient to test transient dependency changes in the local repo.

It might be worth making that choice explicit in the code, e.g.:

```suggestion
  # Use CI-pinned (Hydra-cached) packages and formatter,
  # rather than the local nixpkgs checkout.
  inherit (import ../../../ci { }) pkgs fmt;
```
