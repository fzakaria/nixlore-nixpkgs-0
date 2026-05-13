From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/keycloak: Add option for configuring a vault
Date: Wed, 13 May 2026 00:04:34 +0000
Message-ID: <513785.rc3230567205@nixpkgs.nixlore.dev>
In-Reply-To: <513785.patch.8843bbe07e77@nixpkgs.nixlore.dev>
References: <513785@nixpkgs.nixlore.dev> <513785.patch.8843bbe07e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513785#discussion_r3230567205
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -519,6 +533,7 @@ in
>              quarkus-systemd-notify
>              quarkus-systemd-notify-deployment
>            ]);
> +        vaultType = if (cfg.vault != null) then "file" else null;

```suggestion
        vaultType = if (cfg.vault != null && cfg.vault != { }) then "file" else null;
```

(I think `services.keycloak.vault = {}` still flips `vaultType` to `"file"` and will force a fresh keycloak build even when there are no secrets to mount)
