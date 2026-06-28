From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: add some generalization options
Date: Sun, 28 Jun 2026 11:10:16 +0000
Message-ID: <535695.rc3487771050@nixpkgs.nixlore.dev>
In-Reply-To: <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
References: <535695@nixpkgs.nixlore.dev> <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535695#discussion_r3487771050
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -49,6 +50,50 @@ in
> [...]
> +          if (config.process.reloadSignal != null) then
> +            "${pkgs.coreutils}/bin/kill -${config.process.reloadSignal} $MAINPID"
> +          else
> +            null;
> +        example = lib.literalExpression "''${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +
> +        description = ''
> +          Command for reloading this service.

maybe we can add an additional detail to be clear... command the underlying service manager will use to reload this daemon or some such... 🤔
