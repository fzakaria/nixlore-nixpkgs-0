From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.containers: use stable symlink for catatonit init_path
Date: Tue, 27 Oct 2026 12:46:55 +0000
Message-ID: <535528.rc4388820407@nixpkgs.nixlore.dev>
In-Reply-To: <535528.patch.78ed8204fee7@nixpkgs.nixlore.dev>
References: <535528@nixpkgs.nixlore.dev> <535528.patch.78ed8204fee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535528#discussion_r4388820407
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -175,9 +191,13 @@ in
> [...]
>        virtualisation.containers = {
>          containersConf.settings = {
> -          engine = lib.mkIf cfg.ociSeccompBpfHook.enable {
> -            hooks_dir = [ config.boot.kernelPackages.oci-seccomp-bpf-hook ];
> -          };
> +          engine =
> +            lib.optionalAttrs cfg.init.enable {
> +              init_path = lib.mkDefault "/run/current-system/sw/bin/catatonit";

we can let this point to `/run/current-system/sw/libexec/podman/catatonit`, then we don't have to install catatonit to `environment.systemPackages`
