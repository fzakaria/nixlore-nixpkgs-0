From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/renderdoc: Init module
Date: Sun, 13 Sep 2026 12:17:34 +0000
Message-ID: <562582.rc3999589475@nixpkgs.nixlore.dev>
In-Reply-To: <562582.patch.607ae289163f@nixpkgs.nixlore.dev>
References: <562582@nixpkgs.nixlore.dev> <562582.patch.607ae289163f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562582#discussion_r3999589475
X-GitHub-Login: pbsds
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

I think this is IFD. Can the `implicit_layer.d` or `vulkan` directory instead be made into a symlink?
