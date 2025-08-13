From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.eaf-browser: init at 0-unstable-2025-06-14
Date: Wed, 13 Aug 2025 07:41:28 +0000
Message-ID: <432986.rc2272365140@nixpkgs.nixlore.dev>
In-Reply-To: <432986.patch.13ee3f55f132@nixpkgs.nixlore.dev>
References: <432986@nixpkgs.nixlore.dev> <432986.patch.13ee3f55f132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432986#discussion_r2272365140
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-browser/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-browser/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  postInstall = ''
> +    LISPDIR=$out/share/emacs/site-lisp/elpa/${finalAttrs.ename}-${finalAttrs.melpaVersion}
> +    cp -r node_modules $LISPDIR/
> +  '';
> +
> +  passthru = {
> +    updateScript = unstableGitUpdater { };

`unstableGitUpdater` probably cannot update `hash` of `npmDeps`.  `nix-update-script` probably can.  Please verify that and update `updateScript`.
