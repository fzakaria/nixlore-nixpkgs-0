From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Mon, 11 May 2026 22:24:50 +0000
Message-ID: <514876.rc3222526231@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3222371411@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3222371411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3222526231
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cohomcalg/package.nix b/pkgs/by-name/co/cohomcalg/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  lib,
> +  stdenv,
> +
> +  versionCheckHook,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "cohomcalg";
> +  version = "0.32";

Okay.  This also requires a small `postPatch` hook on the source to change the internal version so as to not break `versionCheckHook`, which expects `cohomcalg --version` to output `v0.32-unstable-2025-09-26`.  Would it be easier to fetch and apply the diff between the desired fixes and the `v0.32` release during `patchPhase` (it's really only 2 commits) and keep the version tag at `v0.32`?
