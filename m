From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solaar: init
Date: Wed, 22 Apr 2026 21:58:39 +0000
Message-ID: <497516.rc3127132271@nixpkgs.nixlore.dev>
In-Reply-To: <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
References: <497516@nixpkgs.nixlore.dev> <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497516#discussion_r3127132271
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/logitech.nix b/nixos/modules/hardware/logitech.nix
> @@ -56,20 +56,11 @@ in
> [...]
>    };
>  
>    config = lib.mkIf (cfg.wireless.enable || cfg.lcd.enable) {
> -    environment.systemPackages =
> -      [ ]
> -      ++ lib.optional cfg.wireless.enable pkgs.ltunify
> -      ++ lib.optional cfg.wireless.enableGraphical pkgs.solaar;
> +    environment.systemPackages = [ ] ++ lib.optional cfg.wireless.enable pkgs.ltunify;

```suggestion
    environment.systemPackages = lib.optional cfg.wireless.enable pkgs.ltunify;
```
