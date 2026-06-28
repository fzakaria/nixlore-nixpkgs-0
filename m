From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watt: init at 1.2.0
Date: Sun, 28 Jun 2026 15:59:50 +0000
Message-ID: <530895.rc3488147564@nixpkgs.nixlore.dev>
In-Reply-To: <530895.patch.451d7918ff45@nixpkgs.nixlore.dev>
References: <530895@nixpkgs.nixlore.dev> <530895.patch.451d7918ff45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530895#discussion_r3488147564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/watt.nix b/nixos/modules/services/hardware/watt.nix
> @@ -0,0 +1,98 @@
> [...]
> +          which conflicts with Watt.
> +        '';
> +      }
> +      {
> +        assertion = !config.services.thermald.enable;
> +        message = ''
> +          You have set services.thermald.enable = true;
> +          which conflicts with Watt.

```suggestion
          You have set services.auto-cpufreq.enable = true which conflicts with Watt.
        '';
      }
      {
        assertion = !config.services.tlp.enable;
        message = ''
          You have set services.tlp.enable = true  which conflicts with Watt.
        '';
      }
      {
        assertion = !config.services.cpupower-gui.enable;
        message = ''
          You have set services.cpupower-gui.enable = true which conflicts with Watt.
        '';
      }
      {
        assertion = !config.services.thermald.enable;
        message = ''
          You have set services.thermald.enable = true which conflicts with Watt.
```
Can we use a function like genAttrs here instead?
