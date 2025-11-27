From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libguestfs appliance nixos
Date: Thu, 27 Nov 2025 19:59:48 +0000
Message-ID: <465581.rc2569880560@nixpkgs.nixlore.dev>
In-Reply-To: <465581.patch.8d3d8e8fc8ac@nixpkgs.nixlore.dev>
References: <465581@nixpkgs.nixlore.dev> <465581.patch.8d3d8e8fc8ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465581#discussion_r2569880560
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs-appliance-nixos/package.nix b/pkgs/by-name/li/libguestfs-appliance-nixos/package.nix
> @@ -0,0 +1,228 @@
> [...]
> +      environment.systemPackages = with pkgs; [
> +        lvm2
> +        parted
> +      ];
> +      systemd.tmpfiles.rules = [
> +        # for some reason, `libguestfs` is adamant on executing binaries
> +        # from `/*bin` instead of looking them up from $PATH
> +        # this was verified by adding packages from

I stumble on this in the past and the explanation is this code here:
https://github.com/libguestfs/libguestfs/blob/4349548c837811fd939ccea5b7032d68605e634d/daemon/guestfsd.c#L181

Outside of test mode it will unconditionally overwrite any existing PATH env.
