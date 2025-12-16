From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Add termios2 patches for glibc 2.42 compat
Date: Tue, 16 Dec 2025 14:00:22 +0000
Message-ID: <471270.rc2623397023@nixpkgs.nixlore.dev>
In-Reply-To: <471270.rc2623016567@nixpkgs.nixlore.dev>
References: <471270@nixpkgs.nixlore.dev> <471270.rc2623016567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471270#discussion_r2623397023
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -268,6 +268,10 @@ stdenv.mkDerivation (finalAttrs: {
>        sha256 = "sha256-oC+bRjEHixv1QEFO9XAm4HHOwoiT+NkhknKGPydnZ5E=";
>        revert = true;
>      })
> +
> +    # Implement termios2 (TCGETS2 etc) for glibc 2.42 compatibility
> +    # https://gitlab.com/qemu-project/qemu/-/issues/3065
> +    ./termios2.patch

Why not fetch directly from the list rather than some downstream?
