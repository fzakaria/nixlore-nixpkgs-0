From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profile-sync-daemon: 6.50 -> 7.00
Date: Mon, 27 Apr 2026 05:21:58 +0000
Message-ID: <500548.rc3145027540@nixpkgs.nixlore.dev>
In-Reply-To: <500548.patch.6a9fb1fe9bab@nixpkgs.nixlore.dev>
References: <500548@nixpkgs.nixlore.dev> <500548.patch.6a9fb1fe9bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500548#discussion_r3145027540
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/profile-sync-daemon/package.nix b/pkgs/by-name/pr/profile-sync-daemon/package.nix
> @@ -3,32 +3,64 @@
> [...]
>      sed -i '/^HOME/d' $out/bin/profile-sync-daemon
> -    substituteInPlace $out/bin/psd-overlay-helper \
> -      --replace "PATH=/usr/bin:/bin" "PATH=${util-linux.bin}/bin:${coreutils}/bin" \
> -      --replace "sudo " "/run/wrappers/bin/sudo "
> +    wrapProgram $out/bin/profile-sync-daemon \
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          coreutils

The script depends on roughly: `fuse-overlayfs fuse3 gnugrep gawk findutils util-linux coreutils rsync kmod net-tools util-linux ncurses gnused systemd procps getent glib`. Those not in your list here are either coming from the users path or defined in module `nixos/modules/services/desktops/profile-sync-daemon.nix`
