From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windscribe: init at 2.24.13
Date: Fri, 11 Sep 2026 02:20:37 +0000
Message-ID: <560735.rc3985375006@nixpkgs.nixlore.dev>
In-Reply-To: <560735.rc3981276366@nixpkgs.nixlore.dev>
References: <560735@nixpkgs.nixlore.dev> <560735.rc3981276366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560735#discussion_r3985375006
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windscribe/package.nix b/pkgs/by-name/wi/windscribe/package.nix
> @@ -0,0 +1,433 @@
> [...]
> +  curl-custom = (curl.override { openssl = openssl-custom; }).overrideAttrs (old: {
> +    patches = (old.patches or [ ]) ++ [
> +      "${ws-vcpkg-registry}/ports/curl/super-large-padding-extension.patch"
> +      "${ws-vcpkg-registry}/ports/curl/Export-SSL_OP_LEGACY_EC_POINT_FORMATS-OpenSSL-option.patch"
> +    ];
> +  });
> +
> +  # 4. Inlined Header Dependencies for wsnet

Also this. Windscribe is using ADVobfuscator's legacy branch. adding a dedicated up-to-date package won't help here either.
