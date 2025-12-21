From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.activemq: init
Date: Sun, 21 Dec 2025 23:59:27 +0000
Message-ID: <473125.rc2638209287@nixpkgs.nixlore.dev>
In-Reply-To: <473125.patch.fa71e52f8d05@nixpkgs.nixlore.dev>
References: <473125@nixpkgs.nixlore.dev> <473125.patch.fa71e52f8d05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473125#discussion_r2638209287
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/amqp/activemq/default.nix b/nixos/modules/services/amqp/activemq/default.nix
> @@ -89,10 +94,19 @@ in
> [...]
> +        default = [ ];
> +        example = lib.literalExpression ''
> +          [
> +            "-Xmx2G"
> +            "-Xms2G"
> +            "-XX:MaxPermSize=512M"
> +            "-Djava.util.logging.config.file=${cfg.configurationDir}/logging.properties"
> +            "-Djava.security.auth.login.config=${cfg.configurationDir}/login.config"

Note for reviewers: required to enable ActiveMQ admin authentication (and enabled by default upstream when using `activemq` official startup script) and for the NixOS test.

However, we cannot enable it globally because it would enable admin/admin as default user/password for ActiveMQ which is very bad for security.

I plan to refactor this module in another PR and add support to modify the user/password through the options.
