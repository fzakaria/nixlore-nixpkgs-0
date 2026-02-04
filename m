From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update references to `nixfmt-rfc-style` to `treefmt`
Date: Wed, 04 Feb 2026 18:20:27 +0000
Message-ID: <486664.rc2765382562@nixpkgs.nixlore.dev>
In-Reply-To: <486664.rc2763622290@nixpkgs.nixlore.dev>
References: <486664@nixpkgs.nixlore.dev> <486664.rc2763622290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486664#discussion_r2765382562
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/shell.nix b/pkgs/development/lisp-modules/shell.nix
> @@ -1,10 +1,10 @@
>  let
> -  pkgs = import ../../../. { };
> -  inherit (pkgs) mkShellNoCC sbcl nixfmt-rfc-style;
> +  inherit (import ../../../ci { }) pkgs fmt;

IIUC, this change is actually a bugfix, yes? We want this code to use the same formatter that CI uses, and the previous code didn't always achieve that.
