From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: init
Date: Tue, 11 Aug 2026 17:01:54 +0000
Message-ID: <511659.rc3760042580@nixpkgs.nixlore.dev>
In-Reply-To: <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
References: <511659@nixpkgs.nixlore.dev> <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511659#discussion_r3760042580
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/kvrocks.nix b/nixos/modules/services/databases/kvrocks.nix
> @@ -0,0 +1,247 @@
> [...]
> +        RuntimeDirectoryMode = "0755";
> +        BindPaths = lib.mkIf (!isDefaultDir) [ dataDir ];
> +        LimitNPROC = lib.mkDefault (alwaysOnThreads + dynamicThreadMargin);
> +        # When rocksdb.max_open_files is -1 (unlimited), fall back to a high limit.
> +        LimitNOFILE = lib.mkDefault (
> +          if maxOpenFiles < 0 then 1048576 else maxclients + maxOpenFiles + openFilesReserved
> +        );
> +        TimeoutSec = 300;

Upstream seems to not set nonblocking on inherited sockets

```suggestion
        TimeoutSec = 300;
        NonBlocking = lib.mkIf useSocketActivation true;
```
