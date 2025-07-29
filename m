From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eaf: init at 0-unstable-2025-07-26
Date: Tue, 29 Jul 2025 06:34:07 +0000
Message-ID: <426156.rc2238677351@nixpkgs.nixlore.dev>
In-Reply-To: <426156@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156#discussion_r2238677351
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf/default.nix
> @@ -0,0 +1,124 @@
> +{
> +  # Basic
> +  lib,
> +  melpaBuild,
> +  fetchFromGitHub,
> +  pkgs,

Generally, we should avoid passing `pkgs` as an argument.  Passing `pkgs` as an argument is not necessary and has many disadvantages:

1. It is not clear which specific packages are needed by this derivation.
2. It is harder to change one specific needed package (say `nodejs`) using the `override` interface.
