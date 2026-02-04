From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgdog: init at 0.1.28
Date: Wed, 04 Feb 2026 10:02:43 +0000
Message-ID: <484232.rc2763185090@nixpkgs.nixlore.dev>
In-Reply-To: <484232.rc2761595458@nixpkgs.nixlore.dev>
References: <484232@nixpkgs.nixlore.dev> <484232.rc2761595458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484232#discussion_r2763185090
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgdog/package.nix b/pkgs/by-name/pg/pgdog/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pkg-config,
> +  rustPlatform,
> +  useMoldLinker,
> +  versionCheckHook,
> +  withMold ? with clangStdenv.hostPlatform; isUnix && !isDarwin,
> +}:
> +let
> +  stdenv = if withMold then useMoldLinker clangStdenv else clangStdenv;

This follows the [official "Installation > From source" guide](https://docs.pgdog.dev/installation/#__tabbed_1_2), where mold is used for Linux targets.
