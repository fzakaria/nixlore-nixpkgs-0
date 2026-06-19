From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s,rke2: clean up manifests via linkFarm on config changes
Date: Fri, 19 Jun 2026 09:12:37 +0000
Message-ID: <520433.rc3441455137@nixpkgs.nixlore.dev>
In-Reply-To: <520433.patch.82fabd9beb55@nixpkgs.nixlore.dev>
References: <520433@nixpkgs.nixlore.dev> <520433.patch.82fabd9beb55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520433#discussion_r3441455137
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -24,6 +24,11 @@
>  
>  - `boot.vesa` has been removed. It was deprecated in 2020 because Xorg now works better with kernel modesetting. If you still need the legacy VESA 800x600 fallback, set `boot.kernelParams = [ "vga=0x317" "nomodeset" ];` directly.
>  
> +- The k3s and rke2 modules now manage manifests declaratively through a linkFarm in the Nix store,
> +  symlinked into a `nixos/` subdirectory under the manifests directory. Previously, individual manifests
> +  were symlinked via systemd-tmpfiles. Old symlinks remaining in
> +  `/var/lib/rancher/${distro}/server/manifests/` should be removed manually after upgrading.
> +

Duplicate changelog entry
