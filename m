From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add warning for `x86_64-darwin` deprecation
Date: Sun, 22 Feb 2026 19:03:07 +0000
Message-ID: <492100.rc2838383031@nixpkgs.nixlore.dev>
In-Reply-To: <492100.rc2830085816@nixpkgs.nixlore.dev>
References: <492100@nixpkgs.nixlore.dev> <492100.rc2830085816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492100#discussion_r2838383031
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/outpaths.nix b/ci/eval/outpaths.nix
> @@ -67,7 +70,9 @@ let
>  
>    nixosJobs = import (path + "/nixos/release.nix") {
>      inherit attrNamesOnly;
> -    supportedSystems = if systems == null then [ builtins.currentSystem ] else systems;
> +    supportedSystems = lib.filter (lib.hasSuffix "-linux") (
> +      if systems == null then [ builtins.currentSystem ] else systems
> +    );

This is https://github.com/NixOS/nixpkgs/pull/492148. It should be safe to merge and backport now; evaluating `nixosTests.simple` for `aarch64-darwin` and `x86_64-darwin` is already somewhat pointless. (Those don’t test anything meaningful about Nixpkgs on Darwin; they are derivations that test a NixOS system using Darwin QEMU – useful for developing and testing NixOS changes on macOS, not useful for CI to measure Hydra load.)
