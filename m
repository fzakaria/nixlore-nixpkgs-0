From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 18 Jun 2026 11:24:45 +0000
Message-ID: <527821.rc3435380339@nixpkgs.nixlore.dev>
In-Reply-To: <527821.patch.cd3f02d26a4e@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.patch.cd3f02d26a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3435380339
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iocaine.nix b/nixos/modules/services/networking/iocaine.nix
> @@ -0,0 +1,254 @@
> [...]
> +        message = ''
> +          Unsupported iocaine version: ${cfg.package.version}!
> +
> +          This module only works with iocaine 3.5.0 and above.
> +        '';
> +      }
> +      {
> +        assertion = (cfg.config == { } && cfg.configPaths != null) || cfg.configPaths == null;

```suggestion
        assertion = (cfg.config != null) != (cfg.configPaths != null);
```

Let's assume `null` means unset, instead of empty.
