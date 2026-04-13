From: "descention" <descention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/llama-cpp: add multi-instance support
Date: Mon, 13 Apr 2026 17:35:42 +0000
Message-ID: <488117.rc3074740896@nixpkgs.nixlore.dev>
In-Reply-To: <488117.patch.88be5a4f2e29@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev> <488117.patch.88be5a4f2e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117#discussion_r3074740896
X-GitHub-Login: descention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
> @@ -705,6 +727,10 @@ in
>                      hf-repo = inst.hfRepo;
>                      hf-file = inst.hfFile;
>                    };
> +              modelsPresetArgs = lib.optionals (inst.modelsPreset != null) [
> +                "--models-preset"
> +                (pkgs.writeText "llama-models-${name}.ini" (lib.generators.toINI { } inst.modelsPreset))

With the default instance, what would the modelsPreset ini be named?
