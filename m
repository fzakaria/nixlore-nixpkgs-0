From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfprint-2-tod1-broadcom: 5.12.018 -> 5.15.285-5.15.010.0; libfprint-2-tod1-broadcom-cv3plus: init at 6.3.299-6.3.040.0
Date: Sun, 23 Nov 2025 16:04:28 +0000
Message-ID: <457679.rc2554174785@nixpkgs.nixlore.dev>
In-Reply-To: <457679.rc2553707124@nixpkgs.nixlore.dev>
References: <457679@nixpkgs.nixlore.dev> <457679.rc2553707124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457679#discussion_r2554174785
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
> @@ -13,13 +13,14 @@
> [...]
> -  src = fetchzip {
> -    url = "http://dell.archive.canonical.com/updates/pool/public/libf/${pname}/${pname}_${version}.orig.tar.gz";
> -    hash = "sha256-0C2PpYpEJNrU+8NT95w4QV0J5nHQisMY94Czw3jQOzw=";
> -    pname = "${pname}-unpacked";
> -    inherit version;
> +  src = fetchgit {
> +    url = "git://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-broadcom/";
> +    branchName = "ubuntu/latest";

I included it for documentation mainly.

I'm not sure how the auto-update infra works. Based on a quick look at the docs, it seems `nixos-update-script` and `gitUpdater` rely on tags named as versions, while upstream's tag names don't respect that.
