From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfpool: init at 1.2.0
Date: Sun, 19 Apr 2026 21:35:04 +0000
Message-ID: <509048.rc3107543281@nixpkgs.nixlore.dev>
In-Reply-To: <509048.patch.033e82448a28@nixpkgs.nixlore.dev>
References: <509048@nixpkgs.nixlore.dev> <509048.patch.033e82448a28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509048#discussion_r3107543281
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfpool/package.nix b/pkgs/by-name/su/surfpool/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    --replace-fail \
> +    'version = "1.1.1"' \
> +    'version = "${finalAttrs.version}"'
> +
> +    # instead of downloading the surfpool-web-ui at build time, we fetch it beforehand and use it
> +    substituteInPlace crates/studio/build.rs \
> +      --replace-fail \
> +        'let url = match env::var("STUDIO_UI_VERSION") {' \

this patch is fine, but maybe submit something upstream to allow passing STUDIO_UI_DIST
