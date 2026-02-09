From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 09 Feb 2026 10:54:54 +0000
Message-ID: <488508.rc2781963888@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2780676316@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2780676316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2781963888
X-GitHub-Login: nikstur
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

I'm pretty sure it doesn't. This is the section in the meson file that does the installation: https://github.com/systemd/systemd/blob/main/src/ssh-generator/meson.build#L28

It only installs a symlink (normally to /etc). I also have an upstream PR that disables this all together if `install_sysconfdir` is disabled (https://github.com/systemd/systemd/pull/40582)
