From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: enable amdgpu-virtio (native context) support
Date: Fri, 28 Nov 2025 06:34:27 +0000
Message-ID: <465852.rc2570603050@nixpkgs.nixlore.dev>
In-Reply-To: <465852.patch.d9f16a2f590a@nixpkgs.nixlore.dev>
References: <465852@nixpkgs.nixlore.dev> <465852.patch.d9f16a2f590a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465852#discussion_r2570603050
X-GitHub-Login: Aleksanaa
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

better to make this an option, and enabled for Linux only.
