From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] lib.strings: small performance cleanups
Date: Sat, 16 May 2026 02:05:26 +0000
Message-ID: <519085.rc3251824514@nixpkgs.nixlore.dev>
In-Reply-To: <519085.patch.ff92c9d15a51@nixpkgs.nixlore.dev>
References: <519085@nixpkgs.nixlore.dev> <519085.patch.ff92c9d15a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519085#discussion_r3251824514
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -564,7 +566,10 @@ rec {
>      :::
>    */
>    makeSearchPath =
> -    subDir: paths: concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
> +    subDir: paths:
> +    concatStringsSep ":" (
> +      concatMap (path: if path != null then [ (path + "/" + subDir) ] else [ ]) paths
> +    );

Might e.g. `substring 1 (-1) (concatStrings (path: if path != null then ":${path}/${subDir}" else "") paths)` do better?
