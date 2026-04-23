From: "0xgsvs" <0xgsvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfpool: init at 1.2.0
Date: Thu, 23 Apr 2026 18:42:26 +0000
Message-ID: <509048.rc3133021497@nixpkgs.nixlore.dev>
In-Reply-To: <509048.rc3107543281@nixpkgs.nixlore.dev>
References: <509048@nixpkgs.nixlore.dev> <509048.rc3107543281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509048#discussion_r3133021497
X-GitHub-Login: 0xgsvs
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

I updated the code a little because there has been a new minor release. Regarding the postpatch, I have opened a PR to the upstream — if it gets merged, I will modify it here. For now, I think we can proceed with what we currently have
