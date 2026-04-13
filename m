From: "descention" <descention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/llama-cpp: add multi-instance support
Date: Mon, 13 Apr 2026 17:54:11 +0000
Message-ID: <488117.rc3074833512@nixpkgs.nixlore.dev>
In-Reply-To: <488117.patch.88be5a4f2e29@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev> <488117.patch.88be5a4f2e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117#discussion_r3074833512
X-GitHub-Login: descention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
> @@ -9,181 +31,793 @@
> [...]
> -{
> +  mkInstanceConfig =
> +    name: inst:
> +    let
> +      basePackage = inst.package;
> +      pkg =
> +        if inst.rocmGpuTargets != null then
> +          basePackage.override { rocmGpuTargets = inst.rocmGpuTargets; }

Is this override to rocmGpuTargets going to cause multiple derivations when set if each instance uses a different target? Could we pool the list of them to a single derivation?
