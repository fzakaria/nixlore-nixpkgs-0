From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic-greeter: add cosmic-randr to PATH; nixos/cosmic-greeter: install cosmic-comp by default
Date: Wed, 08 Oct 2025 18:56:03 +0000
Message-ID: <448844.rc2414754491@nixpkgs.nixlore.dev>
In-Reply-To: <448844.patch.08e84f651286@nixpkgs.nixlore.dev>
References: <448844@nixpkgs.nixlore.dev> <448844.patch.08e84f651286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448844#discussion_r2414754491
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
> @@ -24,6 +24,8 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.cosmic-comp ];

```suggestion
    environment.systemPackages = with pkgs; [ cosmic-comp cosmic-greeter ];
```

Without `cosmic-greeter` here I'm only getting the blank `cosmic-comp` grey screen with cursor. Works 100% fine when I make this change to your PR and apply it.
