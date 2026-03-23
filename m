From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] motioneye: init at 0.43.1
Date: Mon, 23 Mar 2026 17:28:44 +0000
Message-ID: <502230.rc2976499008@nixpkgs.nixlore.dev>
In-Reply-To: <502230.patch.0283946b3678@nixpkgs.nixlore.dev>
References: <502230@nixpkgs.nixlore.dev> <502230.patch.0283946b3678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502230#discussion_r2976499008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/motioneye.nix b/nixos/modules/services/video/motioneye.nix
> @@ -0,0 +1,122 @@
> [...]
> +        "${cfg.settings.conf_path}" = config;
> +        "${cfg.settings.run_path}" = config;
> +        "${cfg.settings.log_path}" = config;
> +        "${cfg.settings.media_path}" = config;
> +      };
> +
> +    environment.etc."motioneye/motioneye.conf".text = lib.concatMapAttrsStringSep "\n" (
> +      key: value: "${key} ${lib.escapeShellArg (toString value)}"

```suggestion
      key: value: "${key} ${lib.escapeShellArg value}"
```
https://github.com/user-attachments/assets/addc9c31-5780-497f-99a2-2e6f3c298605
