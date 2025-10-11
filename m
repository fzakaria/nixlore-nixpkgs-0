From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudPackages.apps.hmr_enabler: fix vendorHash
Date: Sat, 11 Oct 2025 22:27:41 +0000
Message-ID: <451148.c3393703743@nixpkgs.nixlore.dev>
In-Reply-To: <451148@nixpkgs.nixlore.dev>
References: <451148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451148#issuecomment-3393703743
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff -r /nix/store/ghp8gvdi5laigzbddaid4im4fs8brasi-hmr_enabler-composer-vendor-0/vendor/autoload.php /nix/store/lyx8p4548g10r0y4ljxi3kmlwavlay8k-hmr_enabler-composer-vendor-0/vendor/autoload.php
17,20c17
<     trigger_error(
<         $err,
<         E_USER_ERROR
<     );
---
>     throw new RuntimeException($err);
diff -r /nix/store/ghp8gvdi5laigzbddaid4im4fs8brasi-hmr_enabler-composer-vendor-0/vendor/composer/InstalledVersions.php /nix/store/lyx8p4548g10r0y4ljxi3kmlwavlay8k-hmr_enabler-composer-vendor-0/vendor/composer/InstalledVersions.php
29a30,35
>      * @var string|null if set (by reflection by Composer), this should be set to the path where this class is being copied to
>      * @internal
>      */
>     private static $selfDir = null;
> 
>     /**
325a332,343
>      * @return string
>      */
>     private static function getSelfDir()
>     {
>         if (self::$selfDir === null) {
>             self::$selfDir = strtr(__DIR__, '\\', '/');
>         }
> 
>         return self::$selfDir;
>     }
> 
>     /**
339c357
<             $selfDir = strtr(__DIR__, '\\', '/');
---
>             $selfDir = self::getSelfDir();
```
where `/nix/store/ghp8gvdi5laigzbddaid4im4fs8brasi-hmr_enabler-composer-vendor-0` is what you get when building `nextcloud31Packages.apps.hmr_enabler.composerVendor` on master.
This path can be obtained by reverting 3efe58015798d502b35a9c713c1d14a879ea5347 and bd8420d.
