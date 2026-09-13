From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/renderdoc: Init module
Date: Sun, 13 Sep 2026 16:07:56 +0000
Message-ID: <562582.rc4000101869@nixpkgs.nixlore.dev>
In-Reply-To: <562582.rc3999589475@nixpkgs.nixlore.dev>
References: <562582@nixpkgs.nixlore.dev> <562582.rc3999589475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562582#discussion_r4000101869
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

ah, wait. That would make `programs.renderdoc` effectively claim ownership of `etc."vulkan/implicit_layer.d"`. Should we instead perhaps hardcode it and enumerate the layers provided by renderdoc as a simple list of strings? We could put that list in `package.passthru.something` and validate it at build time.
