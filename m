From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moonlight-qt: add module
Date: Tue, 07 Jul 2026 14:29:10 +0000
Message-ID: <537882.rc3537265195@nixpkgs.nixlore.dev>
In-Reply-To: <537882.patch.3b93c072014c@nixpkgs.nixlore.dev>
References: <537882@nixpkgs.nixlore.dev> <537882.patch.3b93c072014c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537882#discussion_r3537265195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/moonlight-qt.nix b/nixos/modules/programs/moonlight-qt.nix
> @@ -0,0 +1,39 @@
> [...]
> +    capSysNice = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = ''
> +        Add the CAP_SYS_NICE capability to Moonlight Qt so that it may raise
> +        its scheduling priority.
> +      '';
> +    };

```suggestion
```
While integrating this into my config I noticed: why do we have this option and need to set it to true? The entire point of the module is to set this, so it should be default and I don't think we even need a way to turn it off.
