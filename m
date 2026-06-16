From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: allow AF_UNIX when log.file=="syslog"
Date: Tue, 16 Jun 2026 00:34:11 +0000
Message-ID: <532141.rc3417398649@nixpkgs.nixlore.dev>
In-Reply-To: <532141.patch.6ac56136e5ca@nixpkgs.nixlore.dev>
References: <532141@nixpkgs.nixlore.dev> <532141.patch.6ac56136e5ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532141#discussion_r3417398649
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -228,6 +228,8 @@ in
>            "AF_INET"
>            "AF_INET6"
>          ]
> +        # AF_UNIX to be able to connect to e.g. /dev/log
> +        ++ lib.optionals (cfg.settings.log.file or "" == "syslog") [ "AF_UNIX" ]

`cfg.settings.log.file or "" == "syslog"` has incorrect precedence: it is parsed as `cfg.settings.log.file or ("" == "syslog")` rather than comparing the defaulted string. This will make the condition behave incorrectly (and may cause type issues). Wrap the defaulting expression in parentheses so the comparison is applied to the string value, e.g. `(cfg.settings.log.file or "") == "syslog"`.
