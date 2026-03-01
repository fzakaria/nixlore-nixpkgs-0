From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: restore using ExecCondition
Date: Sun, 01 Mar 2026 13:04:42 +0000
Message-ID: <495272.rc2869000455@nixpkgs.nixlore.dev>
In-Reply-To: <495272.patch.8bb083f55b5e@nixpkgs.nixlore.dev>
References: <495272@nixpkgs.nixlore.dev> <495272.patch.8bb083f55b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495272#discussion_r2869000455
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1519,6 +1502,7 @@ in
>                Type = "exec";
>                User = "nextcloud";
>                LoadCredential = runtimeSystemdCredentials;
> +              ExecCondition = "${phpCli} -f ${webroot}/occ status -e";

```suggestion
              ExecCondition = "${phpCli} -f ${webroot}/occ status --exit-code";
```
