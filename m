From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: update composer parameters and variable expansion
Date: Sat, 26 Jul 2025 19:00:57 +0000
Message-ID: <428443.rc2233178472@nixpkgs.nixlore.dev>
In-Reply-To: <428443.rc2232999586@nixpkgs.nixlore.dev>
References: <428443@nixpkgs.nixlore.dev> <428443.rc2232999586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428443#discussion_r2233178472
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
> @@ -35,9 +32,9 @@ composerVendorConfigureHook() {
>        --no-interaction \
>        --no-progress \
>        --optimize-autoloader \
> -      "${composerNoDev}" \
> -      "${composerNoPlugins}" \
> -      "${composerNoScripts}" \
> +      ${composerNoDev:+$composerNoDev} \

@drupol That did it! The only issue is that the override code I wrote keeps referencing the `vendorHash` from the original package, but I think that's fine. Users implementing a pinned package will just need to write a custom package (which I tested and works fine). That is probably cleaner than trying to mess with overrides.
