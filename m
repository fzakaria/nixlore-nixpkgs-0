From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lib/systems: move kernel configuration out of the platform structure"
Date: Tue, 16 Jun 2026 01:00:17 +0000
Message-ID: <532148.rc3417495299@nixpkgs.nixlore.dev>
In-Reply-To: <532148.patch.49f4bffd2105@nixpkgs.nixlore.dev>
References: <532148@nixpkgs.nixlore.dev> <532148.patch.49f4bffd2105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532148#discussion_r3417495299
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -27,12 +27,13 @@
> [...]
> +  # Note that `img` is a real package, but is set to this default in `all-packages.nix`.
>    # ----------------------------
>    customQemu ? null,
>    kernel ? linux,
>    # Name of the kernel image file inside the `kernel` output.
>    kernelImage ?
> -    kernel.target or (throw ''
> +    stdenv.hostPlatform.linux-kernel.target or kernel.target or (throw ''

This part of the revert conflicted with #530764
