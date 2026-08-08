From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacsPackages.manualPackages: update on 2025-12-06
Date: Sat, 08 Aug 2026 14:23:47 +0000
Message-ID: <468382.rc3740851180@nixpkgs.nixlore.dev>
In-Reply-To: <468382.patch.834b0372be09@nixpkgs.nixlore.dev>
References: <468382@nixpkgs.nixlore.dev> <468382.patch.834b0372be09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468382#discussion_r3740851180
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/package.nix
> @@ -16,7 +16,7 @@ melpaBuild {
>      hash = "sha256-jV5V3TRY+D3cPSz3yFwVWn9yInhGOYIaUTPEhsOBxto=";
>    };
>  
> -  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };

I do not see good reason for this change so I reverted it in https://github.com/NixOS/nixpkgs/pull/550498.

Both updateScripts work.
