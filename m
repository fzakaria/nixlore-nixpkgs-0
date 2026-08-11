From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: init
Date: Tue, 11 Aug 2026 10:53:32 +0000
Message-ID: <511659.rc3757296621@nixpkgs.nixlore.dev>
In-Reply-To: <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
References: <511659@nixpkgs.nixlore.dev> <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511659#discussion_r3757296621
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/kvrocks.nix b/nixos/modules/services/databases/kvrocks.nix
> @@ -0,0 +1,158 @@
> [...]
> +        Restart = "on-failure";
> +        RestartSec = "10s";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        StateDirectory = "kvrocks";
> +        RuntimeDirectory = "kvrocks";
> +        LimitNOFILE = 100000;
> +        LimitNPROC = 4096;

This could probably be tied to the [`workers`](https://github.com/apache/kvrocks/blob/3c1ac18172777cef83bbd6d287c1d28fd4231fba/kvrocks.conf#L39-L40) option, might need to add 1 for the main process.
