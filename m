From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: pass outpaths via cachix instead of artifacts
Date: Fri, 22 Aug 2025 06:37:13 +0000
Message-ID: <435535.rc2292838135@nixpkgs.nixlore.dev>
In-Reply-To: <435535.rc2292154970@nixpkgs.nixlore.dev>
References: <435535@nixpkgs.nixlore.dev> <435535.rc2292154970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435535#discussion_r2292838135
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -140,6 +140,8 @@ let
>          env = {
>            inherit evalSystem chunkSize;
>          };
> +        __structuredAttrs = true;
> +        unsafeDiscardReferences.out = true;

That's because the JSON file with all the outpaths contains... outpaths! Aka paths to `/nix/store/...`. Some of these will count as dependencies - those that are present on the system during eval.

That means... if you're substituting that, Nix will try to substitute all those dependencies as well, which *potentially* leads to more downloads than required.

No matter what, these outpaths in the JSON file should not count as dependencies.
