From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: don't treat renames as rebuilds
Date: Wed, 06 Aug 2025 16:16:21 +0000
Message-ID: <431448.rc2257677477@nixpkgs.nixlore.dev>
In-Reply-To: <431448.rc2257641306@nixpkgs.nixlore.dev>
References: <431448@nixpkgs.nixlore.dev> <431448.rc2257641306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431448#discussion_r2257677477
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/diff.nix b/ci/eval/diff.nix
> @@ -35,6 +44,7 @@ let
>          # Filter out attributes that are the same as the new value
>          && (v != (new.${n}))
>        ) old;
> +      rebuilds = filterKeys (_: v: lib.any (v': !(oldOutputs ? ${v'})) (lib.attrValues v)) new;

Added *some* comment, but not sure whether that's helpful, yet.
