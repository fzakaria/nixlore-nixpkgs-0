From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: move glib-untested overrides into package.nix
Date: Tue, 03 Feb 2026 01:52:31 +0000
Message-ID: <485673.rc2756775816@nixpkgs.nixlore.dev>
In-Reply-To: <485673.rc2752283992@nixpkgs.nixlore.dev>
References: <485673@nixpkgs.nixlore.dev> <485673.rc2752283992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485673#discussion_r2756775816
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
> @@ -72,317 +73,327 @@ let
> [...]
> +  finalAttrs:
> +  let
> +    glib-untested = finalAttrs.finalPackage.overrideAttrs { doCheck = false; };
> +    # break dependency cycles
> +    # these things are only used for tests, they don't get into the closure
> +    shared-mime-info' = shared-mime-info.override { glib = glib-untested; };
> +    desktop-file-utils' = desktop-file-utils.override { glib = glib-untested; };
> +  in

I'm not a huge fan of the 300-line indentation shift caused by adding this let-in block. The diff [with whitespace ignored](https://github.com/NixOS/nixpkgs/pull/485673/changes?w=1) is not so bad, though.

If these bindings need using in multiple places _and_ need access to `finalAttrs` then I suppose we need this let block. One workaround would be to define them in `passthru` (or normal drv attrs) and access them via `finalAttrs.passthru`. But that's probably an anti-pattern in this case, so I guess we just accept the indentation-diff.
