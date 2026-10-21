From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: fix eval on numeric workerProcesses
Date: Wed, 21 Oct 2026 18:18:54 +0000
Message-ID: <576886.rc4340369987@nixpkgs.nixlore.dev>
In-Reply-To: <576886.patch.d5ba98285c50@nixpkgs.nixlore.dev>
References: <576886@nixpkgs.nixlore.dev> <576886.patch.d5ba98285c50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576886#discussion_r4340369987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -195,7 +195,7 @@ let
>          error_log ${cfg.logError};
>          daemon off;
>  
> -        worker_processes ${cfg.workerProcesses};
> +        worker_processes ${toString cfg.workerProcesses};

I would also like to request to update the wording in the release notes. Any duplicate directive causes nginx to crash:

```
nginx: [emerg] "worker_processes" directive is duplicate in /etc/nginx/nginx.conf:2047
```

which I think we should mention, so that people that are right now using this option take it out of their config.
