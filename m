From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rush-lyrics: init at 6.5.1
Date: Sat, 18 Jul 2026 17:27:16 +0000
Message-ID: <531990.rc3608833987@nixpkgs.nixlore.dev>
In-Reply-To: <531990.patch.40f0c14b9ed1@nixpkgs.nixlore.dev>
References: <531990@nixpkgs.nixlore.dev> <531990.patch.40f0c14b9ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531990#discussion_r3608833987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rush-lyrics/package.nix b/pkgs/by-name/ru/rush-lyrics/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +
> +    # Strip Android KMP library plugin and configuration
> +    for file in shared/*/build.gradle.kts; do
> +      substituteInPlace "$file" \
> +        --replace-fail "alias(libs.plugins.android.kotlin.multiplatform.library)" ""
> +    done
> +
> +    # Remove Android blocks

Should we do this with a patch instead? This seems rather complicated and big.
