From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.info-variable-pitch: init at 0-unstable-2022-06-18
Date: Tue, 18 Aug 2026 00:55:43 +0000
Message-ID: <552854.rc3800084195@nixpkgs.nixlore.dev>
In-Reply-To: <552854.patch.eb2f17318c9a@nixpkgs.nixlore.dev>
References: <552854@nixpkgs.nixlore.dev> <552854.patch.eb2f17318c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552854#discussion_r3800084195
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/info-variable-pitch/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/info-variable-pitch/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +}:
> +melpaBuild rec {
> +  pname = "info-variable-pitch";
> +  version = "0-unstable-2022-06-18";
> +  src = fetchFromGitHub {
> +    owner = "kisaragi-hiu";
> +    repo = "info-variable-pitch";
> +    rev = "${version}";

If you want to use an unstable version, set `rev` to a git revision hash.

If you want to use a release version since this package has a `0.2.0` tag, change `version` to `0.2.0` and reference it like this: `rev = "v${finalAttrs.version}"`

Choose `updateScript` accordingly.
