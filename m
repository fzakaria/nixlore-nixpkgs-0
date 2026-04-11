From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logind: only enable if systemd-logind was built
Date: Sat, 11 Apr 2026 18:29:22 +0000
Message-ID: <508968.rc3068400317@nixpkgs.nixlore.dev>
In-Reply-To: <508968.rc3068325685@nixpkgs.nixlore.dev>
References: <508968@nixpkgs.nixlore.dev> <508968.rc3068325685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508968#discussion_r3068400317
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/logind.nix b/nixos/modules/system/boot/systemd/logind.nix
> @@ -40,7 +40,7 @@
>      };
>    };
>  
> -  config = {
> +  config = lib.mkIf (config.systemd.package.withLogind) {

Sure; thanks for taking a look. Change made.
