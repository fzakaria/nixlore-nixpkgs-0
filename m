From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libguestfs appliance nixos
Date: Fri, 28 Nov 2025 06:46:43 +0000
Message-ID: <465581.rc2570620386@nixpkgs.nixlore.dev>
In-Reply-To: <465581.rc2569880560@nixpkgs.nixlore.dev>
References: <465581@nixpkgs.nixlore.dev> <465581.rc2569880560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465581#discussion_r2570620386
X-GitHub-Login: thefossguy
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

I'll update the comment to point to the code and and BZ issue.
