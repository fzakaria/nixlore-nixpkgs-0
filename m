From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eglot-booster: init at 0-unstable-2025-07-16
Date: Sat, 16 Aug 2025 02:22:41 +0000
Message-ID: <434002.rc2280143502@nixpkgs.nixlore.dev>
In-Reply-To: <434002.patch.1b3bdd450f65@nixpkgs.nixlore.dev>
References: <434002@nixpkgs.nixlore.dev> <434002.patch.1b3bdd450f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434002#discussion_r2280143502
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-booster/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-booster/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +melpaBuild {
> +  pname = "eglot-booster";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jdtsmith";
> +    repo = "eglot-booster";
> +    rev = "e6daa6bcaf4aceee29c8a5a949b43eb1b89900ed";

Since upstream does not `tag` versions, our `updateScirpt` cannot find the correct `version`. I think there are two ways forward:
1. Do not use `updateScript` and use version `0.1.0`.
2. Use `updateScript` and ignore upstream version `0.1.0` (use this format instead `0-unstable-YYYY-MM-DD`) [doc](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)
