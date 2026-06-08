From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: enable __structuredAttrs
Date: Mon, 08 Jun 2026 03:01:38 +0000
Message-ID: <528753.rc3370625939@nixpkgs.nixlore.dev>
In-Reply-To: <528753.rc3370542792@nixpkgs.nixlore.dev>
References: <528753@nixpkgs.nixlore.dev> <528753.rc3370542792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528753#discussion_r3370625939
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -488,6 +488,9 @@ stdenv.mkDerivation (finalAttrs: {
>      };
>    };
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;

I’ve dropped `strictDeps`. Any suggestions on the best placement for the remaining `_structuredAttrs` line? I had assumed they would go good together, but if I move the change to where you have put `strictDeps` on #529355, we'll get a conflict later.

Feel free to add this change as a new commit on #529355, I think it's going to be less work overall.
