From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.difftastic-nvim: init at 0.0.9
Date: Mon, 01 Jun 2026 09:21:37 +0000
Message-ID: <526605.rc3333014177@nixpkgs.nixlore.dev>
In-Reply-To: <526605.patch.2fb8f5e5a4c3@nixpkgs.nixlore.dev>
References: <526605@nixpkgs.nixlore.dev> <526605.patch.2fb8f5e5a4c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526605#discussion_r3333014177
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  vimUtils,
> +  rustPlatform,
> +  stdenv,
> +  nix-update-script,
> +  fetchFromGitHub,
> +}:
> +let
> +  version = "0.0.9";

issue: from the [readme's requirements section](https://github.com/clabby/difftastic.nvim#requirements):

> This plugin requires difftastic with aligned_lines support in JSON output. This feature is available in main, though hasn't yet landed in a release.

That means it can't be used with the current `difftastic` package in nixpkgs.

suggestion: Package this externally as a flake for now and hold off on packaging it here until a difftastic release with the required feature lands in nixpkgs.
