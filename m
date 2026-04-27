From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profile-sync-daemon: 6.50 -> 7.00
Date: Mon, 27 Apr 2026 06:11:06 +0000
Message-ID: <500548.rc3145175223@nixpkgs.nixlore.dev>
In-Reply-To: <500548.rc3145027540@nixpkgs.nixlore.dev>
References: <500548@nixpkgs.nixlore.dev> <500548.rc3145027540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500548#discussion_r3145175223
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

In cases like this (packaging bash scripts) recholve can be useful. https://github.com/nixos/nixpkgs/blob/master/pkgs/development/misc/resholve/README.md
