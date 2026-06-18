From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 18 Jun 2026 11:23:14 +0000
Message-ID: <527821.rc3435372827@nixpkgs.nixlore.dev>
In-Reply-To: <527821.patch.cd3f02d26a4e@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.patch.cd3f02d26a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3435372827
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iocaine.nix b/nixos/modules/services/networking/iocaine.nix
> @@ -0,0 +1,254 @@
> [...]
> +        }
> +      '';
> +    };
> +
> +    configPaths = mkOption {
> +      type = nullOr (listOf str);
> +      default = null;
> +      description = "Configuration paths to run iocaine with. Takes precedence over `config`.";

```suggestion
      description = "Configuration paths to run iocaine with.";
```

This is wrong, since you already assert on one or the other.

Can you explain in the description, why this would be useful? Also, since iocaine supports multiple config files, why couldn't we pass them all?
