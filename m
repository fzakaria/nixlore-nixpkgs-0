From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11.persistenced: fix build
Date: Wed, 03 Sep 2025 14:52:17 +0000
Message-ID: <439514.rc2319244199@nixpkgs.nixlore.dev>
In-Reply-To: <439514.patch.575a7b2687f2@nixpkgs.nixlore.dev>
References: <439514@nixpkgs.nixlore.dev> <439514.patch.575a7b2687f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439514#discussion_r2319244199
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
> @@ -39,10 +50,10 @@ stdenv.mkDerivation {
> [...]
> -  meta = with lib; {
> -    homepage = "https://www.nvidia.com/object/unix.html";
> -    description = "Settings application for NVIDIA graphics cards";
> -    license = licenses.unfreeRedistributable;
> +  meta = {
> +    homepage = "https://github.com/NVIDIA/nvidia-persistenced";
> +    description = "NVIDIA driver persistence daemon";
> +    license = lib.licenses.mit;

These cosmetic/changes unrelated to the "build fix" should be in a separate commit. 

Also we should really add an explanation for this in the commit message, especially the license check. 

Otherwise LGTM.
