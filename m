From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: 29.4 -> 30.2
Date: Sat, 06 Sep 2025 15:32:01 +0000
Message-ID: <440245.rc2327715351@nixpkgs.nixlore.dev>
In-Reply-To: <440245.rc2327530256@nixpkgs.nixlore.dev>
References: <440245@nixpkgs.nixlore.dev> <440245.rc2327530256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440245#discussion_r2327715351
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -117,26 +120,11 @@ in
> [...]
> -      (fetchpatch {
> -        url = "https://gitweb.gentoo.org/proj/emacs-patches.git/plain/emacs/29.4/06_all_man.patch?id=f24370de4de0a37304958ec1569d5c50c1745b7f";
> -        hash = "sha256-Vdf6GF5YmGoHTkxiD9mdYH0hgvfovZwrqYN1NQ++U1w=";
> -      })
> -    ];
> -
> -    meta.knownVulnerabilities = [ ];
> +    rev = "ef4f2f150b435b4b391b7560d95161f679a5ee50";

> Deliberately not using the tag? If so, this should follow the `⟨base version⟩-unstable-YYYY-MM-DD` version format we use for unreleased commits.

I thought something along those lines, but then I realized that `x.y.50` versions are *developmental snapshots* by definition (and, hence, *unstable*), in the Emacs release process. Shouldn’t that suffice, then? Otherwise, each new update to future commits will require manually updating the synthetic version you propose, whilst adhering to *The Emacs Way™*, would not¹.

¹: Until an actual release is tagged, that is.

I would perhaps suggest just using the tagged version provided by the fork, unless the latest commits since are essential for running Emacs smoothly.

Does that make sense?
