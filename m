From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Thu, 02 Apr 2026 22:50:41 +0000
Message-ID: <506150.rc3030716750@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3030716750
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,50 @@
> +{
> +  stdenv,
> +  fetchurl,
> +  lib,
> +  runCommand,
> +  testers,
> +}:

This package just installs a prebuilt binary and doesn’t compile anything. In `pkgs/by-name`, similar binary-only packages typically use `stdenvNoCC.mkDerivation` (often with `strictDeps = true`) to avoid pulling in unnecessary compiler toolchain dependencies (e.g. `pkgs/by-name/so/softnet/package.nix:6` and `pkgs/by-name/al/alcove/package.nix:9`). Consider switching from `stdenv` to `stdenvNoCC` here.
