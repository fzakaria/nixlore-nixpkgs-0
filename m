From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Sat, 31 Jan 2026 13:19:53 +0000
Message-ID: <456521.rc2749556906@nixpkgs.nixlore.dev>
In-Reply-To: <456521.patch.ee3ccfdce2ec@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.patch.ee3ccfdce2ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r2749556906
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/pterodactyl-panel/package.nix b/pkgs/by-name/pt/pterodactyl-panel/package.nix

The `dataDir` can't currently be changed in the module. You have to probably override the `dataDir` for the user to be able to change it.
Example: 
```nix 
panel-package = cfg.package.override { dataDir = cfg.dataDir; };
```

You can also take a look at [my implementation ](https://github.com/Hythera/nix-pelican/blob/8e6d7afafb5d2710cc8eb12cf0974b2f20a2419f/pelican/panel/module.nix#L7-L10) on how to fix this.
