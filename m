From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Wed, 03 Jun 2026 15:38:19 +0000
Message-ID: <519313.rc3349867117@nixpkgs.nixlore.dev>
In-Reply-To: <519313.rc3325835772@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.rc3325835772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r3349867117
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
> @@ -19,10 +19,14 @@ stdenv.mkDerivation {
>  
>    src =
>      if open then
> -      fetchFromGitHub {
> +      fetchFromGithubOrNvidia {

That still sounds like a hack and a bad idea, it means someone might try setting their own hashes; find the hash for open, then find the hash for modprobe and then suddenly get a build error when the old sources get cleaned up.

You're free to offer it as a separate PR.
