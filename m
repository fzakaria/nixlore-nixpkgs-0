From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.virtualbox: move to pkgs/by-name/vi/virtualbox/kernel.nix and fix override
Date: Sat, 28 Nov 2026 23:03:41 +0000
Message-ID: <594659.rc4729164579@nixpkgs.nixlore.dev>
In-Reply-To: <594659.patch.0ef46068eaf7@nixpkgs.nixlore.dev>
References: <594659@nixpkgs.nixlore.dev> <594659.patch.0ef46068eaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594659#discussion_r4729164579
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-host.nix b/nixos/modules/virtualisation/virtualbox-host.nix
> @@ -14,11 +14,17 @@ let
> [...]
> -    extensionPack = if cfg.enableExtensionPack then pkgs.virtualboxExtpack else null;
> +    extensionPack =
> +      if cfg.enableExtensionPack then
> +        pkgs.virtualboxExtpack.override {
> +          virtualboxHardened = cfg.package;
> +        }
> +      else
> +        null;

After my previous comment, there's no `virtualboxHardened` argument to override so this diff can be reverted:

```suggestion
    extensionPack = if cfg.enableExtensionPack then pkgs.virtualboxExtpack else null;
```
