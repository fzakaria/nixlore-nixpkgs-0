From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sv-lang: 7.0 -> 9.1
Date: Wed, 15 Oct 2025 16:58:52 +0000
Message-ID: <452145.rc2433347102@nixpkgs.nixlore.dev>
In-Reply-To: <452145.rc2431595655@nixpkgs.nixlore.dev>
References: <452145@nixpkgs.nixlore.dev> <452145.rc2431595655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452145#discussion_r2433347102
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
> @@ -13,18 +13,19 @@
> [...]
>    };
>  
>    postPatch = ''
> -    substituteInPlace external/CMakeLists.txt \
> -      --replace-fail 'set(mimalloc_min_version "2.1")' 'set(mimalloc_min_version "${lib.versions.majorMinor mimalloc.version}")'
> +    substituteInPlace external/CMakeLists.txt --replace-fail \
> +      'set(mimalloc_min_version "2.2")' \
> +      'set(mimalloc_min_version "${lib.versions.majorMinor mimalloc.version}")'

I'm not convinced, but I'll let the maintainer decide. In the meantime, could you move the style change to a separate commit?
