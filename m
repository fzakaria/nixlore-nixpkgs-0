From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden-cli: manually prune deps
Date: Sun, 01 Nov 2026 23:09:42 +0000
Message-ID: <581914.rc4437750664@nixpkgs.nixlore.dev>
In-Reply-To: <581914.rc4437735070@nixpkgs.nixlore.dev>
References: <581914@nixpkgs.nixlore.dev> <581914.rc4437735070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581914#discussion_r4437750664
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -56,6 +54,9 @@ buildNpmPackage (finalAttrs: {
>      "--ignore-scripts"
>    ];
>  
> +  # We manually prune since the standard prune doesn't work for some reason

I found that this isn't an issue in npm 10.x, is this an npm 11.x change? Like, looking at the closure size of this package from nixpkgs-unstable, it's the ~240mb I have before removing source maps here. This appears to be an npm 11 regression, unless I'm missing something here. Also thank you for identifying why, at least for this circumstance.
