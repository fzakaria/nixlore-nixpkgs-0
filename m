From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/renderdoc: Init module
Date: Sun, 13 Sep 2026 17:35:39 +0000
Message-ID: <562582.rc4000329627@nixpkgs.nixlore.dev>
In-Reply-To: <562582.rc3999589475@nixpkgs.nixlore.dev>
References: <562582@nixpkgs.nixlore.dev> <562582.rc3999589475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562582#discussion_r4000329627
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/renderdoc.nix b/nixos/modules/programs/renderdoc.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = lib.optional (cfg.package != null) cfg.package;
> +
> +    environment.etc = lib.mkIf (cfg.installVulkanLayer && cfg.package != null) (
> +      lib.mapAttrs' (
> +        name: _: lib.nameValuePair "vulkan/implicit_layer.d/${name}" { source = "${layerDir}/${name}"; }
> +      ) (builtins.readDir layerDir)

I have added `renderdoc.passthru.vulkanLayers` that the module uses aswell as a test to ensure the layers exist

I have a feeling CI may fail for now since the passthru didnt exist prior, but i have tested locally and it seems fine
