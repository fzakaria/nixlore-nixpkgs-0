From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] vimPlugins: update on 2026-10-24
Date: Sat, 24 Oct 2026 05:03:39 +0000
Message-ID: <578161.rc4366064766@nixpkgs.nixlore.dev>
In-Reply-To: <578161.patch.3449d6e0f42b@nixpkgs.nixlore.dev>
References: <578161@nixpkgs.nixlore.dev> <578161.patch.3449d6e0f42b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578161#discussion_r4366064766
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -7227,12 +7227,12 @@ final: prev: {
> [...]
>      src = fetchFromGitHub {
>        owner = "justinmk";
>        repo = "guh.nvim";
> -      rev = "943779f7cdb0acee203985ad531fb53ff95d9c8e";
> -      hash = "sha256-IfcrDH4B5J4aeV/Ff8mZ93nh3TNNoX/miZRWn6uMcu0=";
> +      rev = "88933bcb2ec0b9dc472957665bc8455863449b93";
> +      hash = "sha256-LzMJkTe7ZCqrFdQ/r+zkcJrWmdCrLRt8NpCfPxpCtQY=";
>      };

issue: guh.nvim requires Nvim nightly/0.13+.
[this commit](https://github.com/justinmk/guh.nvim/commit/88933bcb2ec0b9dc472957665bc8455863449b93#diff-23c186c8206da9a08b4f2dae2746ed571e0eedb5387aca20302ba9d39e1ab4fa) (and maybe also previous ones) breaks accidental compatibility with Nvim 0.12.

suggestion: pin guh.nvim to the 0.0.1 tag (it's over a year old though) or pin to a commit that's known to work with Nvim 0.12.
