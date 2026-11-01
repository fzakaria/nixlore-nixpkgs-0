From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden-cli: manually prune deps
Date: Sun, 01 Nov 2026 23:36:53 +0000
Message-ID: <581914.rc4437833094@nixpkgs.nixlore.dev>
In-Reply-To: <581914.rc4437735070@nixpkgs.nixlore.dev>
References: <581914@nixpkgs.nixlore.dev> <581914.rc4437735070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581914#discussion_r4437833094
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -56,6 +54,9 @@ buildNpmPackage (finalAttrs: {
>      "--ignore-scripts"
>    ];
>  
> +  # We manually prune since the standard prune doesn't work for some reason

Yes, this changes between npm 10.9.9 and 11.19.0. I tested both on the same Node 24 runtime with identical workspace dependencies and prune flags: npm 10 removes the root dev dependencies, while npm 11 leaves them behind.

I also rebuilt Bitwarden with Node 22/npm 10 and the standard prune, and it removed the dev dependencies without the workaround. If we want to be more specific, the comment can mention npm 11 specifically.
