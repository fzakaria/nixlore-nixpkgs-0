From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.activemq: init
Date: Mon, 09 Mar 2026 23:08:35 +0000
Message-ID: <473125.rc2908397829@nixpkgs.nixlore.dev>
In-Reply-To: <473125.patch.fa71e52f8d05@nixpkgs.nixlore.dev>
References: <473125@nixpkgs.nixlore.dev> <473125.patch.fa71e52f8d05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473125#discussion_r2908397829
X-GitHub-Login: SuperSandro2000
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

```suggestion
          ${lib.escapeShellArgs cfg.extraJavaOptions} ActiveMQBroker "${cfg.configurationURI}"
```
