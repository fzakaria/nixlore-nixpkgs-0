From: "fredclausen" <fredclausen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skia: 144-unstable-2025-12-02 -> 148-unstable-2026-06-23, ladybird: 0-unstable-2026-06-05 -> 0-unstable-2026-07-06
Date: Fri, 17 Jul 2026 17:52:39 +0000
Message-ID: <539002.rc3605126303@nixpkgs.nixlore.dev>
In-Reply-To: <539002.rc3600995638@nixpkgs.nixlore.dev>
References: <539002@nixpkgs.nixlore.dev> <539002.rc3600995638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539002#discussion_r3605126303
X-GitHub-Login: fredclausen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -180,6 +246,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    dontWrapQtApps = stdenv.hostPlatform.isDarwin;
>  
> +  # Point the RequestServer sandbox at the Nix CA bundle via --certificate (see
> +  # caBundle above). Only the browser entry points (Ladybird, WebDriver) accept
> +  # and forward --certificate to the RequestServer child; the other installed
> +  # binaries (js, and the libexec helpers) do not, so wrap only those two.
> +  # Runs after wrapQtAppsHook, so it wraps the already-Qt-wrapped launchers.
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''

You're right. Originally, I kept the change to what I could directly test, but I checked SandboxMacOS.cpp and the Seatbelt sandbox consumes --certificate the same way Landlock does (it adds the cert's directory to the allowlist), and cacert isn't platform-conditional, so the same fix applies. I've extended the wrapper to Darwin too.
