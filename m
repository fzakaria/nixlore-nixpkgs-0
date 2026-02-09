From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 09 Feb 2026 05:28:37 +0000
Message-ID: <488508.rc2780676316@nixpkgs.nixlore.dev>
In-Reply-To: <488508.patch.6e92ac9c5860@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.patch.6e92ac9c5860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2780676316
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -455,7 +449,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.mesonOption "swapoff-path" "${lib.getOutput "swap" util-linux}/sbin/swapoff")
>  
>      # SSH
> -    (lib.mesonOption "sshconfdir" "")
> +    (lib.mesonOption "sshconfdir" "${placeholder "out"}/etc/ssh")

> We can simple let meson install the dropin to $out/etc/ssh where it does not harm.

I'd have to dig through the old PRs and discussions, but I seem to recall that yes it did indeed cause harm...
