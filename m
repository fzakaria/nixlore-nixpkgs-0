From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: 0.42.0 -> 0.44.0
Date: Tue, 17 Nov 2026 18:43:56 +0000
Message-ID: <589524.rc4604146806@nixpkgs.nixlore.dev>
In-Reply-To: <589524.patch.d849f991c735@nixpkgs.nixlore.dev>
References: <589524@nixpkgs.nixlore.dev> <589524.patch.d849f991c735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589524#discussion_r4604146806
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headroom/package.nix b/pkgs/by-name/he/headroom/package.nix
> @@ -140,6 +135,11 @@ pythonPackages.buildPythonApplication (finalAttrs: {
>      rustPlatform.maturinBuildHook
>    ];
>  
> +  pythonRelaxDeps = [
> +    # Upstream only raised these floors for CVE fixes
> +    "click"
> +    "opentelemetry-api"

Can be removed once https://github.com/NixOS/nixpkgs/pull/585167 lands in `master`.
