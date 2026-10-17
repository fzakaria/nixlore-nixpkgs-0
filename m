From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] romm: 5.2.0 -> 5.3.1
Date: Sat, 17 Oct 2026 00:40:30 +0000
Message-ID: <568721.rc4300529541@nixpkgs.nixlore.dev>
In-Reply-To: <568721.patch.8a4611683753@nixpkgs.nixlore.dev>
References: <568721@nixpkgs.nixlore.dev> <568721.patch.8a4611683753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568721#discussion_r4300529541
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/romm.nix b/nixos/modules/services/web-apps/romm.nix
> @@ -361,8 +359,19 @@ in
> [...]
> +    systemd.services.romm-scan-worker = {
> +      description = "RomM RQ scan worker";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "romm.service" ];
> +      requires = [ "romm.service" ];
> +      environment = commonEnv;
> +      serviceConfig = commonServiceConfig // {
> +        ExecStart = "${cfg.package}/bin/romm-scan-worker";

```suggestion
        ExecStart = lib.getExe' cfg.package "romm-scan-worker";
```
