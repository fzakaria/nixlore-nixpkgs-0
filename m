From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use (u)mount binaries from /run/wrappers/bin/
Date: Sat, 23 May 2026 13:44:17 +0000
Message-ID: <523349.rc3292864559@nixpkgs.nixlore.dev>
In-Reply-To: <523349.patch.e08abe78d91f@nixpkgs.nixlore.dev>
References: <523349@nixpkgs.nixlore.dev> <523349.patch.e08abe78d91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349#discussion_r3292864559
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -433,8 +433,8 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.mesonOption "nologin-path" "${lib.getOutput "login" util-linux}/bin/nologin")
>  
>      # Mount
> -    (lib.mesonOption "mount-path" "${lib.getOutput "mount" util-linux}/bin/mount")
> -    (lib.mesonOption "umount-path" "${lib.getOutput "mount" util-linux}/bin/umount")
> +    (lib.mesonOption "mount-path" "/run/wrappers/bin/mount")
> +    (lib.mesonOption "umount-path" "/run/wrappers/bin/umount")

Well this is just wrong, if you're building a kernel outside of NixOS, this path won't even exist.
