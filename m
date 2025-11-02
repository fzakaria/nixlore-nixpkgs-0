From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/request-reviews: untangle owner-related bash code
Date: Sun, 02 Nov 2025 10:55:50 +0000
Message-ID: <457503.rc2484755285@nixpkgs.nixlore.dev>
In-Reply-To: <457503.rc2484020898@nixpkgs.nixlore.dev>
References: <457503@nixpkgs.nixlore.dev> <457503.rc2484020898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457503#discussion_r2484755285
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/default.nix b/ci/request-reviews/default.nix
> @@ -3,20 +3,15 @@
> [...]
>    src = lib.fileset.toSource {
>      root = ./.;
>      fileset = lib.fileset.unions [
> -      ./get-code-owners.sh
>        ./request-reviewers.sh
> -      ./request-code-owner-reviews.sh
>      ];
>    };

Both here and in the other case, I opted for the simplest change possible right now, without any refactoring: The idea is to get rid of the remaining `request-reviewers.sh` very soon, because #456481 will rewrite it in github-script.
