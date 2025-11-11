From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: use finalAttrs.src for all immich derivations
Date: Tue, 11 Nov 2025 15:02:20 +0000
Message-ID: <460603.rc2514574430@nixpkgs.nixlore.dev>
In-Reply-To: <460603.patch.70b94cbb0b99@nixpkgs.nixlore.dev>
References: <460603@nixpkgs.nixlore.dev> <460603.patch.70b94cbb0b99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460603#discussion_r2514574430
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -446,7 +446,7 @@ in
>        wantedBy = [ "multi-user.target" ];
>        inherit (cfg.machine-learning) environment;
>        serviceConfig = commonServiceConfig // {
> -        ExecStart = lib.getExe (cfg.package.machine-learning.override { immich = cfg.package; });
> +        ExecStart = lib.getExe (cfg.package.machine-learning);

```suggestion
        ExecStart = lib.getExe cfg.package.machine-learning;
```
