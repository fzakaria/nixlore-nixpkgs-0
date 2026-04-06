From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/telemt: init module
Date: Mon, 06 Apr 2026 16:36:26 +0000
Message-ID: <504272.rc3040488832@nixpkgs.nixlore.dev>
In-Reply-To: <504272.patch.8cbf3ebedf70@nixpkgs.nixlore.dev>
References: <504272@nixpkgs.nixlore.dev> <504272.patch.8cbf3ebedf70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504272#discussion_r3040488832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/telemt.nix b/nixos/modules/services/networking/telemt.nix
> @@ -0,0 +1,215 @@
> [...]
> +        message = ''
> +          Provide configuration via exactly one of these methods:
> +            - Set `services.telemt.settings` with Nix attribute set, or
> +            - Set `services.telemt.configFile` with path to external TOML file.
> +        '';
> +      }
> +      {
> +        assertion = !cfg.openFirewall || cfg.configFile == null;

```suggestion
        assertion = cfg.openFirewall -> cfg.configFile == null;
```
