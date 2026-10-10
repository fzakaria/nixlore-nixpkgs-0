From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Sat, 10 Oct 2026 11:59:51 +0000
Message-ID: <473267.rc4237537793@nixpkgs.nixlore.dev>
In-Reply-To: <473267.patch.dd173a4c8f3b@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev> <473267.patch.dd173a4c8f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#discussion_r4237537793
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
> @@ -149,17 +153,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    (lib.cmakeBool "XRT_FEATURE_SERVICE" serviceSupport)
> +    (lib.cmakeBool "XRT_FEATURE_SERVICE" (serviceSupport && !clientLibOnly))
>      (lib.cmakeBool "XRT_HAVE_TRACY" tracingSupport)
>      (lib.cmakeBool "XRT_FEATURE_TRACING" tracingSupport)
>      (lib.cmakeBool "XRT_OPENXR_INSTALL_ABSOLUTE_RUNTIME_PATH" true)
> +  ]
> +  ++ lib.optionals clientLibOnly [
> +    (lib.cmakeBool "XRT_FEATURE_CLIENT_WITHOUT_SERVICE" true)

If we forcefully disable `XRT_FEATURE_SERVICE` above, then this should take `serviceSupport` as the value.

Monado describes this option as

> Enable building OpenXR runtime as IPC client without simultaneously building the service

So if we always turn this on, it will not be possible to build a standalone client lib (See https://monado.pages.freedesktop.org/monado/understanding-targets.html for details on how service vs. standalone compare)
