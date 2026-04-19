From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] memos: 0.25.3 -> 0.26.2
Date: Sun, 19 Apr 2026 10:55:44 +0000
Message-ID: <510707.rc3106709690@nixpkgs.nixlore.dev>
In-Reply-To: <510707.patch.0b3263cec41d@nixpkgs.nixlore.dev>
References: <510707@nixpkgs.nixlore.dev> <510707.patch.0b3263cec41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510707#discussion_r3106709690
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -1,198 +1,182 @@
> [...]
> +          MEMOS_PORT = toString cfg.settings.port;
> +          MEMOS_ADDR = lib.mkIf (cfg.settings.address != null) cfg.settings.address;
> +          MEMOS_UNIX_SOCK = lib.mkIf (cfg.settings.unixSocket != null) cfg.settings.unixSocket;
> +          MEMOS_DATA = toString cfg.settings.dataDir;
> +          MEMOS_DRIVER = cfg.settings.databaseDriver;
> +          MEMOS_DSN = lib.mkIf (cfg.settings.databaseSourceName != null) cfg.settings.databaseSourceName;
> +          MEMOS_INSTANCE_URL = lib.mkIf (cfg.settings.instanceUrl != null) cfg.settings.instanceUrl;
> +        };

See my general comment on this review but IMO this should not be set like this
