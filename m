From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.activemq: init
Date: Mon, 22 Dec 2025 00:03:11 +0000
Message-ID: <473125.rc2638218506@nixpkgs.nixlore.dev>
In-Reply-To: <473125.patch.fa71e52f8d05@nixpkgs.nixlore.dev>
References: <473125@nixpkgs.nixlore.dev> <473125.patch.fa71e52f8d05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473125#discussion_r2638218506
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/amqp/activemq/default.nix b/nixos/modules/services/amqp/activemq/default.nix
> @@ -122,20 +137,21 @@ in
> [...]
>          exec java \
>            ${
>              lib.concatStringsSep " \\\n" (
>                lib.mapAttrsToList (name: value: "-D${name}=${value}") cfg.javaProperties
>              )
>            } \
> -          ${cfg.extraJavaOptions} ActiveMQBroker "${cfg.configurationURI}"
> +          ${toString cfg.extraJavaOptions} ActiveMQBroker "${cfg.configurationURI}"

Note: I think we should use official upstream `activemq` startup script instead to replace the custom ActiveMQBroker.java here.

https://github.com/apache/activemq/blob/main/assembly/src/release/bin/activemq
