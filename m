From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualbox-guest: add package option
Date: Tue, 01 Sep 2026 04:33:24 +0000
Message-ID: <552123.rc3900795377@nixpkgs.nixlore.dev>
In-Reply-To: <552123.patch.8d5c75981600@nixpkgs.nixlore.dev>
References: <552123@nixpkgs.nixlore.dev> <552123.patch.8d5c75981600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552123#discussion_r3900795377
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -66,6 +65,8 @@ in
>        description = "Whether to enable the VirtualBox service and other guest additions.";
>      };
>  
> +    package = lib.mkPackageOption config.boot.kernelPackages "virtualboxGuestAdditions" { };

This renders incorrectly in the manual. I believe this should fix it:


```suggestion
    package = lib.mkPackageOption config.boot.kernelPackages "virtualboxGuestAdditions" {
      pkgsText = "config.boot.kernelPackages";
    };
```
