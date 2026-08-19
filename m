From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix interpreter paths in contrib scripts
Date: Wed, 19 Aug 2026 22:09:40 +0000
Message-ID: <553198.rc3817088054@nixpkgs.nixlore.dev>
In-Reply-To: <553198.patch.1e8e68e5a934@nixpkgs.nixlore.dev>
References: <553198@nixpkgs.nixlore.dev> <553198.patch.1e8e68e5a934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553198#discussion_r3817088054
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -412,6 +422,11 @@ stdenv.mkDerivation (finalAttrs: {
>      done
>    ''
>  
> +  + lib.optionalString pythonSupport ''
> +    substituteInPlace $out/share/git/contrib/fast-import/import-zips.py \

`patchShebangs`?
