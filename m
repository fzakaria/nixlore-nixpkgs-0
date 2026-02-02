From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: move glib-untested overrides into package.nix
Date: Mon, 02 Feb 2026 02:12:49 +0000
Message-ID: <485673.rc2752283992@nixpkgs.nixlore.dev>
In-Reply-To: <485673.patch.5f987f22e321@nixpkgs.nixlore.dev>
References: <485673@nixpkgs.nixlore.dev> <485673.patch.5f987f22e321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485673#discussion_r2752283992
X-GitHub-Login: gepbird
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

What about moving it to the outside, `let-in`? `finalAttrs.finalPackage` needs to be replaced with `glib` for that.

(Since these are only used for tests, I wouldn't put it at the "imports" section for better overriding like `glib-untested ? glib.overrideAttrs { doCheck = false; }` contrary to what I recommended in related PRs.)
