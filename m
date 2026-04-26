From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] darwin.sourceRelease: 14.4/15.4/15.6 -> 26.3
Date: Sun, 26 Apr 2026 00:55:57 +0000
Message-ID: <511211.rc3142800789@nixpkgs.nixlore.dev>
In-Reply-To: <511211.patch.25b86489c924@nixpkgs.nixlore.dev>
References: <511211@nixpkgs.nixlore.dev> <511211.patch.25b86489c924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511211#discussion_r3142800789
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/xn/xnuHeaders/package.nix b/pkgs/os-specific/darwin/by-name/xn/xnuHeaders/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +  AvailabilityVersions,
> +}:
> +
> +let
> +  inherit (stdenv.hostPlatform) darwinArch;
> +
> +  buildPrefix = buildPackages.clangStdenv.cc.targetPrefix;
> +  inherit (stdenv.cc) targetPrefix;

These names are a bit misleading: `stdenv.cc.targetPrefix` is actually the prefix for the compiler targeting the *host* platform, so `buildPrefix` and `targetPrefix` aren’t a pair.

Since the latter isn’t used anywhere, the former is only used in one place, and `darwinArch` is only used in two places, perhaps best to drop these and just be explicit.
