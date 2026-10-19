From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudPackages: add assistant
Date: Mon, 19 Oct 2026 17:27:53 +0000
Message-ID: <568349.rc4316797784@nixpkgs.nixlore.dev>
In-Reply-To: <568349.patch.25bac275eede@nixpkgs.nixlore.dev>
References: <568349@nixpkgs.nixlore.dev> <568349.patch.25bac275eede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568349#discussion_r4316797784
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1447,6 +1457,30 @@ in
> [...]
> +            ];
> +            startLimitIntervalSec = 60;
> +            startLimitBurst = 20;
> +            serviceConfig = {
> +              Type = "simple";
> +              User = "nextcloud";
> +              ExecStart = "${lib.getExe occ} taskprocessing:worker -v";
> +              Restart = "always";

Why not
```suggestion
              Restart = "on-failure";
```
?
