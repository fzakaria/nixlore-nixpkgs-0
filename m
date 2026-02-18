From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openproject: init at 17.9.1
Date: Wed, 18 Feb 2026 13:52:58 +0000
Message-ID: <491672.rc2822471000@nixpkgs.nixlore.dev>
In-Reply-To: <491672.patch.9e4b214d6bbc@nixpkgs.nixlore.dev>
References: <491672@nixpkgs.nixlore.dev> <491672.patch.9e4b214d6bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491672#discussion_r2822471000
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openproject/package.nix b/pkgs/by-name/op/openproject/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +  version = "17.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "opf";
> +    repo = "openproject";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-24HuVTSoCqfF1eEpNQuqlyxrAkoqVKJkhz14tvaCcNI=";
> +  };

Usage of `src` here seems a bit unclear / redundant with `origSrc`/`src` in let.

Since this got changed with the last force push, my guess is that this was an attempt to fix the evaluation error on hydra ...
