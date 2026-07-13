From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentrack: 2026.1.0-unstable-2026-06-18 -> 2026.1.0-unstable-2026-07-09, add macOS support
Date: Mon, 13 Jul 2026 21:58:41 +0000
Message-ID: <540739.rc3574436580@nixpkgs.nixlore.dev>
In-Reply-To: <540739.patch.56ea501f3bae@nixpkgs.nixlore.dev>
References: <540739@nixpkgs.nixlore.dev> <540739.patch.56ea501f3bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540739#discussion_r3574436580
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
> @@ -12,24 +12,30 @@
> [...]
>    wineWow64Packages,
>    onnxruntime,
>    nix-update-script,
>    v4l-utils,
>    withWine ? stdenv.targetPlatform.isx86_64,
>  }:
> +let
> +  inherit (stdenv.targetPlatform) isLinux isDarwin;

why targetPlatform and not hostPlatform?
