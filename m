From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/renderdoc: Init module
Date: Sun, 13 Sep 2026 12:18:38 +0000
Message-ID: <562582.rc3999591411@nixpkgs.nixlore.dev>
In-Reply-To: <562582.patch.607ae289163f@nixpkgs.nixlore.dev>
References: <562582@nixpkgs.nixlore.dev> <562582.patch.607ae289163f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562582#discussion_r3999591411
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/renderdoc.nix b/nixos/modules/programs/renderdoc.nix
> @@ -0,0 +1,41 @@
> [...]
> +  layerDir = "${cfg.package}/share/vulkan/implicit_layer.d";
> +in
> +{
> +  options.programs.renderdoc = {
> +    enable = lib.mkEnableOption "RenderDoc is a frame-capture based graphics debugger.";
> +
> +    package = lib.mkPackageOption pkgs "renderdoc" {
> +      nullable = true;

making `package` nullable is a very neat pattern to avoid adding it to `environment.systemPackages`, TIL. However, in this case it also gates the `environment.etc` changes making it have the same effect as `enable = false`. I don't think it gives us anything in this case.


```suggestion
```
