From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: add systemd credential support
Date: Fri, 26 Jun 2026 10:36:41 +0000
Message-ID: <534307.rc3480792685@nixpkgs.nixlore.dev>
In-Reply-To: <534307.rc3458356130@nixpkgs.nixlore.dev>
References: <534307@nixpkgs.nixlore.dev> <534307.rc3458356130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534307#discussion_r3480792685
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -373,5 +375,20 @@ in
> [...]
> +    };
> +
> +    systemd.services.systemd-tmpfiles-resetup = {
> +      serviceConfig.ImportCredential = [ "org.nixos.nix.settings" ];
> +    };
> +
> +    systemd.tmpfiles.settings."nix-provision"."/etc/nix/provision.conf"."f^" = {
> +      user = "root";

I don't know how lix/nix works. Does `/etc/nix/nix.conf` get read by the daemon and passed to the client? or does the client also open this file?
