From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove optional builtins prefixes from prelude functions
Date: Sun, 21 Sep 2025 08:48:42 +0000
Message-ID: <444432.rc2366114759@nixpkgs.nixlore.dev>
In-Reply-To: <444432.rc2365899255@nixpkgs.nixlore.dev>
References: <444432@nixpkgs.nixlore.dev> <444432.rc2365899255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444432#discussion_r2366114759
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/utils.nix b/ci/eval/compare/utils.nix
> @@ -66,7 +66,7 @@ rec {
>    */
>    convertToPackagePlatformAttrs =
>      packagePlatformPaths:
> -    builtins.filter (x: x != null) (builtins.map convertToPackagePlatformAttr packagePlatformPaths);
> +    builtins.filter (x: x != null) (map convertToPackagePlatformAttr packagePlatformPaths);

While `filter` is a builtin, it is not available in global scope, the prefix can't be removed there.
