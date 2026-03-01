From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: restore using ExecCondition
Date: Sun, 01 Mar 2026 13:04:15 +0000
Message-ID: <495272.rc2869000062@nixpkgs.nixlore.dev>
In-Reply-To: <495272.patch.8bb083f55b5e@nixpkgs.nixlore.dev>
References: <495272@nixpkgs.nixlore.dev> <495272.patch.8bb083f55b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495272#discussion_r2869000062
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1472,21 +1472,12 @@ in
> [...]
> -
> -              ${phpCli} -f ${webroot}/cron.php
> -            '';
>              serviceConfig = {
>                Type = "exec";
>                User = "nextcloud";
>                KillMode = "process";
> +              ExecCondition = "${phpCli} -f ${webroot}/occ status -e";

```suggestion
              ExecCondition = "${phpCli} -f ${webroot}/occ status --exit-code";
```
