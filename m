From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e-imzo: add disable-startup option
Date: Sat, 22 Aug 2026 21:16:45 +0000
Message-ID: <541835.rc3837033453@nixpkgs.nixlore.dev>
In-Reply-To: <541835.patch.1906a49dc2c6@nixpkgs.nixlore.dev>
References: <541835@nixpkgs.nixlore.dev> <541835.patch.1906a49dc2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541835#discussion_r3837033453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/e-imzo.nix b/nixos/modules/services/security/e-imzo.nix
> @@ -22,17 +24,17 @@ in
> [...]
>        ];
> -      wants = [
> +      after = lib.optionals (!cfg.disable-startup) [
>          "network-online.target"
>          "graphical.target"
>        ];
> -      wantedBy = [ "default.target" ];
> +      wantedBy = lib.optionals (!cfg.disable-startup) [ "default.target" ];

```suggestion
      wantedBy = lib.optionals cfg.autostart [ "default.target" ];
```
