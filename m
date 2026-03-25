From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Wed, 25 Mar 2026 14:49:19 +0000
Message-ID: <461699.rc2988768035@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.ff845382d1fa@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.ff845382d1fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2988768035
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/cataclysm-dda.section.md b/doc/packages/cataclysm-dda.section.md
> @@ -1,100 +1,162 @@
> [...]
> -The default configuration directory is `~/.cataclysm-dda`. If you prefer
> -`$XDG_CONFIG_HOME/cataclysm-dda`, override the derivation:
> +The default configuration directory is `$XDG_CONFIG_HOME/.cataclysm-dda`. If you prefer
> +`~/.cataclysm-dda`, override the derivation:
> 
>  ```nix
> -cataclysm-dda.override { useXdgDir = true; }
> +cataclsymPackages.dark-days-ahead.overrideAttrs { useXdgDir = false; }

To reflect what the `cataclysm-dda` package did:

```suggestion
cataclsymPackages.dark-days-ahead.withTiles.overrideAttrs { useXdgDir = false; }
```
