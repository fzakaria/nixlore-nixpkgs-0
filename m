From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: add systemd credential support
Date: Tue, 23 Jun 2026 08:56:04 +0000
Message-ID: <534307.rc3458356130@nixpkgs.nixlore.dev>
In-Reply-To: <534307.patch.77e9387bcc48@nixpkgs.nixlore.dev>
References: <534307@nixpkgs.nixlore.dev> <534307.patch.77e9387bcc48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534307#discussion_r3458356130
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

0444? Or not owned by root but the nix-daemon user? (if not root)
