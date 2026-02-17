From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: fix darwin build
Date: Tue, 17 Feb 2026 19:30:44 +0000
Message-ID: <438033.rc2818714740@nixpkgs.nixlore.dev>
In-Reply-To: <438033.patch.c1b73e154102@nixpkgs.nixlore.dev>
References: <438033@nixpkgs.nixlore.dev> <438033.patch.c1b73e154102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438033#discussion_r2818714740
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
> @@ -73,46 +113,61 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      ''target_os="linux"''
> +      ''target_cpu="${chromiumRosettaStone.cpu stdenv.hostPlatform}"''
> +      ''pkg_config="${stdenv.cc.targetPrefix}pkg-config"''
> +      "use_sysroot=false"
> +      "is_clang=false"
> +      "treat_warnings_as_errors=false"
> +      "use_llvm_libatomic=false"
> +      "use_custom_libcxx=false"

`target_cpu`, `treat_warnings_as_errors`, `use_llvm_libatomic`, and `use_custom_libcxx` can be moved to the common flags.
