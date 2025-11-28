From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: enable amdgpu-virtio (native context) support
Date: Fri, 28 Nov 2025 07:23:03 +0000
Message-ID: <465852.rc2570681068@nixpkgs.nixlore.dev>
In-Reply-To: <465852.rc2570603050@nixpkgs.nixlore.dev>
References: <465852@nixpkgs.nixlore.dev> <465852.rc2570603050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465852#discussion_r2570681068
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -217,6 +217,10 @@ stdenv.mkDerivation {
>      # is ignored when freedreno is not being built.
>      (lib.mesonOption "freedreno-kmds" "msm,kgsl,virtio,wsl")
>  
> +    # Enable virtio-gpu kernel mode driver (native context) support for amdgpu as well.
> +    # This option is ignored when RadeonSI/RADV are not being built.
> +    (lib.mesonBool "amdgpu-virtio" true)

Those drivers don't even exist on Darwin. The only things that Mesa can build on Darwin are GLX via AppleGL and KosmicKrisp, a Vulkan layer on top of Metal.
