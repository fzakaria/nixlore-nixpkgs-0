From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.elpaca: 0-unstable-2025-02-16 -> 0-unstable-2025-11-06
Date: Sat, 03 Jan 2026 09:42:20 +0000
Message-ID: <470901.rc2658828303@nixpkgs.nixlore.dev>
In-Reply-To: <470901.patch.515ed78687e9@nixpkgs.nixlore.dev>
References: <470901@nixpkgs.nixlore.dev> <470901.patch.515ed78687e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470901#discussion_r2658828303
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
> @@ -6,25 +6,67 @@
> [...]
> +  # Disables warnings related to being used with package.el and not matching the installer
> +  # Points the elpaca-repos-directory to the installed package in the nix store
> +  postPatch =
> +    let
> +      siteVersion = lib.concatStrings (lib.drop 2 (lib.splitVersion version));
> +    in
> +    ''
> +      mv extensions/* .

A more idiomatic way is to set `files = ''(:defaults "extensions")'';`.
