From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 16:17:28 +0000
Message-ID: <461881.rc3328990704@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3328990704
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  cmakeFlags = [
> +    "-GNinja"
> +    "-DLauncher_QT_VERSION_MAJOR=${lib.versions.major kdePackages.qtbase.version}"
> +    "-DLauncher_BUILD_PLATFORM=nixpkgs"
> +  ]
> +  ++ lib.optionals enableLTO [ "-DENABLE_LTO=on" ]
> +  ++ lib.optionals (msaClientID != null) [ "-DLauncher_MSA_CLIENT_ID=${msaClientID}" ]
> +  ++ lib.optionals msaRequired [ "-DLauncher_STRICT_DRM=on" ];

Drop the shadowed `INSTALL_BUNDLE` flag (forced in `postPatch`) and point Sparkle at the vendored archive.

```suggestion
  ++ lib.optionals msaRequired [ "-DLauncher_STRICT_DRM=on" ]
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
    # Inert auto-updater feed; source Sparkle from the vendored copy.
    "-DMACOSX_SPARKLE_UPDATE_FEED_URL="
    "-DMACOSX_SPARKLE_DOWNLOAD_URL=file://${sparkle}"
    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/Applications/"
  ];
```
