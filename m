From: "prophetofxenu" <prophetofxenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fluentd: add environmentFile option
Date: Sun, 22 Nov 2026 23:48:42 +0000
Message-ID: <575059.rc4660631492@nixpkgs.nixlore.dev>
In-Reply-To: <575059.rc4650598196@nixpkgs.nixlore.dev>
References: <575059@nixpkgs.nixlore.dev> <575059.rc4650598196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575059#discussion_r4660631492
X-GitHub-Login: prophetofxenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/fluentd.nix b/nixos/modules/services/logging/fluentd.nix
> @@ -45,6 +55,7 @@ in
>        serviceConfig = {
>          ExecStart = "${cfg.package}/bin/fluentd -c ${pkgs.writeText "fluentd.conf" cfg.config} ${pluginArgs}";
>          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];

I don't see a reason why it would be. There's no mention of this preference in the nixpkgs manual. There are far more options using [singular](https://search.nixos.org/options?channel=26.05&query=environmentFile&type=options) over [plural](https://search.nixos.org/options?channel=26.05&query=environmentFiles&type=options). I understand the appeal of being able to specify multiple env files, but don't see the immediate use case for it, and specifying a single path over a list of paths seems more intuitive to me.
