From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport release-25.05] python3Packages.django_5: 5.1 -> 5.2
Date: Wed, 13 Aug 2025 20:09:40 +0000
Message-ID: <432476.rc2274517447@nixpkgs.nixlore.dev>
In-Reply-To: <432476.patch.b4cb86374378@nixpkgs.nixlore.dev>
References: <432476@nixpkgs.nixlore.dev> <432476.patch.b4cb86374378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432476#discussion_r2274517447
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3962,8 +3962,11 @@ self: super: with self; {
>  
>    django_4 = callPackage ../development/python-modules/django/4.nix { };
>  
> -  # Pre-release
> -  django_5 = callPackage ../development/python-modules/django/5.nix { };
> +  django_5 = self.django_5_2;
> +
> +  django_5_1 = callPackage ../development/python-modules/django/5_1.nix { };

Seems like this fails with:

```
error: path '/nix/store/ywlv9sf8xs39d7fwh74glwf37pdz40ar-source/pkgs/development/python-modules/django/5_1.nix' does not exist
```
