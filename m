From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mesh-llm: init module
Date: Fri, 20 Nov 2026 03:02:49 +0000
Message-ID: <581183.rc4637979360@nixpkgs.nixlore.dev>
In-Reply-To: <581183.patch.f8d19a39cc1c@nixpkgs.nixlore.dev>
References: <581183@nixpkgs.nixlore.dev> <581183.patch.f8d19a39cc1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581183#discussion_r4637979360
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mesh-llm.md b/nixos/modules/services/misc/mesh-llm.md
> @@ -0,0 +1,157 @@
> [...]
> +
> +```nix
> +{ pkgs, ... }:
> +{
> +  services.mesh-llm.package = pkgs.mesh-llm.override {
> +    skippy-native-runtime = pkgs.skippy-native-runtime.override {
> +      cudaSupport = true;
> +      cudaPackages = pkgs.cudaPackages_12;

This is fraught with peril. CUDA version must be a global configuration. Change the default package set in an overlay, not in ad-hoc arguments.
