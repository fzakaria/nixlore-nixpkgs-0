From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Thu, 15 Jan 2026 03:53:16 +0000
Message-ID: <473267.rc2692908174@nixpkgs.nixlore.dev>
In-Reply-To: <473267.patch.dd173a4c8f3b@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev> <473267.patch.dd173a4c8f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#discussion_r2692908174
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
> @@ -139,17 +143,47 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (lib.cmakeBool "XRT_FEATURE_DEBUG_GUI" false)
> +    (lib.cmakeBool "XRT_FEATURE_WINDOW_PEEK" false)
> +    (lib.cmakeBool "XRT_FEATURE_SLAM" false)
> +    (lib.cmakeBool "XRT_MODULE_MONADO_CLI" false)
> +    (lib.cmakeBool "XRT_MODULE_MONADO_GUI" false)
> +    (lib.cmakeBool "XRT_MODULE_MERCURY_HANDTRACKING" false)
> +    (lib.cmakeBool "XRT_BUILD_SAMPLES" false)
>    ];

```suggestion
  ++ lib.optionals clientLibOnly [
    (lib.cmakeBool "XRT_FEATURE_CLIENT_WITHOUT_SERVICE" true)
    (lib.cmakeBool "XRT_FEATURE_STEAMVR_PLUGIN" false)
    (lib.cmakeBool "XRT_HAVE_LIBUVC" false)
    (lib.cmakeBool "XRT_HAVE_LIBUSB" false)
    (lib.cmakeBool "XRT_HAVE_JPEG" false)
    (lib.cmakeBool "XRT_HAVE_HIDAPI" false)
    (lib.cmakeBool "XRT_HAVE_GST" false)
    (lib.cmakeBool "XRT_HAVE_BLUETOOTH" false)
    (lib.cmakeBool "XRT_FEATURE_DEBUG_GUI" false)
    (lib.cmakeBool "XRT_FEATURE_WINDOW_PEEK" false)
    (lib.cmakeBool "XRT_FEATURE_SLAM" false)
    (lib.cmakeBool "XRT_MODULE_MONADO_CLI" false)
    (lib.cmakeBool "XRT_MODULE_MONADO_GUI" false)
    (lib.cmakeBool "XRT_MODULE_MERCURY_HANDTRACKING" false)
    (lib.cmakeBool "XRT_BUILD_SAMPLES" false)
];
```
