From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.activemq: init
Date: Mon, 09 Mar 2026 23:04:05 +0000
Message-ID: <473125.rc2908384840@nixpkgs.nixlore.dev>
In-Reply-To: <473125.patch.fa71e52f8d05@nixpkgs.nixlore.dev>
References: <473125@nixpkgs.nixlore.dev> <473125.patch.fa71e52f8d05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473125#discussion_r2908384840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/amqp/activemq/default.nix b/nixos/modules/services/amqp/activemq/default.nix
> @@ -26,23 +26,25 @@ in
> [...]
> -        '';
> +      enable = lib.mkEnableOption "Apache ActiveMQ message broker service";
> +
> +      package = lib.mkPackageOption pkgs "activemq" { };
> +
> +      jdk = lib.mkPackageOption pkgs "JDK" {
> +        default = "jdk17_headless";
>        };

Can we take this from the package somehow to make updates less prone to error?
