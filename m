From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 21:05:57 +0000
Message-ID: <461881.rc3329322714@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3329322714
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +  ++ lib.optionals (msaClientID != null) [ "-DLauncher_MSA_CLIENT_ID=${msaClientID}" ]
> +  ++ lib.optionals msaRequired [ "-DLauncher_STRICT_DRM=on" ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Inert auto-updater feed; source Sparkle from the vendored copy.
> +    "-DMACOSX_SPARKLE_UPDATE_FEED_URL="
> +    "-DMACOSX_SPARKLE_DOWNLOAD_URL=file://${finalAttrs.sparkle}"
> +    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/Applications/"
> +  ];

FYI we should be using `lib`'s cmake helpers, [`lib.cmakeBool`](https://noogle.dev/f/lib/cmakeBool/), [`lib.cmakeFeature`](https://noogle.dev/f/lib/cmakeFeature/), and [`lib.cmakeOptionType`](https://noogle.dev/f/lib/cmakeOptionType/).

If you grep for them in Nixpkgs, you'll find plenty of examples 🙂
