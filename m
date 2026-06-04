From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Thu, 04 Jun 2026 20:05:58 +0000
Message-ID: <511524.rc3358570301@nixpkgs.nixlore.dev>
In-Reply-To: <511524.patch.d63d353258b2@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev> <511524.patch.d63d353258b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#discussion_r3358570301
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/mathlib/default.nix b/pkgs/development/lean-modules/mathlib/default.nix
> @@ -12,41 +14,87 @@
> [...]
> -    description = "Mathematical library for Lean 4";
> -    homepage = "https://github.com/leanprover-community/mathlib4";
> -    license = lib.licenses.asl20;
> -    maintainers = with lib.maintainers; [
> -      nadja-y
> -      niklashh
> +let
> +  leangz-raw = leangz.overrideAttrs { cargoBuildNoDefaultFeatures = true; };

```suggestion
  # build leangz without zstd support, to improve Hydra's xz compression ratio
  leangz-raw = leangz.overrideAttrs { cargoBuildNoDefaultFeatures = true; };
```
