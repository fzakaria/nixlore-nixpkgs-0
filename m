From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.python314: fix build
Date: Sun, 22 Mar 2026 00:10:49 +0000
Message-ID: <502058.rc2970590169@nixpkgs.nixlore.dev>
In-Reply-To: <502058.rc2970528500@nixpkgs.nixlore.dev>
References: <502058@nixpkgs.nixlore.dev> <502058.rc2970528500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502058#discussion_r2970590169
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -427,6 +427,11 @@ stdenv.mkDerivation (finalAttrs: {
>      # backport fix for https://github.com/python/cpython/issues/95855
>      ./platform-triplet-detection.patch
>    ]
> +  ++ optionals (static && pythonAtLeast "3.14") [

I also felt icky but seeing other patches applied conditionally as well, e.g. `mimetypes.patch`.

Will send a staging follow-up if it merges.
