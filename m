From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update references to `nixfmt-rfc-style` to `treefmt`
Date: Wed, 04 Feb 2026 19:42:34 +0000
Message-ID: <486664.rc2765703740@nixpkgs.nixlore.dev>
In-Reply-To: <486664.rc2763622290@nixpkgs.nixlore.dev>
References: <486664@nixpkgs.nixlore.dev> <486664.rc2763622290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486664#discussion_r2765703740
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

The more fundamental change is switching to the CI-pinned Nixpkgs instance; `(import ./ci { }).pkgs` vs `import ./.`.

Both that _and_ using the correct formatter are improvements, I just think we benefit by being explicit about it.
