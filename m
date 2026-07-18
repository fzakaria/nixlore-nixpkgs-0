From: "Irgendeinwer" <Irgendeinwer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rush-lyrics: init at 6.5.1
Date: Sat, 18 Jul 2026 17:47:46 +0000
Message-ID: <531990.rc3608866719@nixpkgs.nixlore.dev>
In-Reply-To: <531990.rc3608833987@nixpkgs.nixlore.dev>
References: <531990@nixpkgs.nixlore.dev> <531990.rc3608833987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531990#discussion_r3608866719
X-GitHub-Login: Irgendeinwer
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

Good idea. I've moved the Android-removal into `remove-android.patch` to simplify the `postPatch` :)
