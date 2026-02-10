From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: move glib-untested overrides into package.nix
Date: Tue, 10 Feb 2026 01:35:45 +0000
Message-ID: <485673.rc2785347941@nixpkgs.nixlore.dev>
In-Reply-To: <485673.rc2752283992@nixpkgs.nixlore.dev>
References: <485673@nixpkgs.nixlore.dev> <485673.rc2752283992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485673#discussion_r2785347941
X-GitHub-Login: qweered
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

Oh, actually they were needed for nix-build -A glib.tests.withChecks, reverting
