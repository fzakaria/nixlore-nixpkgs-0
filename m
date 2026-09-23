From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weblate: Fix compilation and module test
Date: Wed, 23 Sep 2026 19:51:00 +0000
Message-ID: <565943.rc4086650793@nixpkgs.nixlore.dev>
In-Reply-To: <565943.patch.9b8340bc569e@nixpkgs.nixlore.dev>
References: <565943@nixpkgs.nixlore.dev> <565943.patch.9b8340bc569e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565943#discussion_r4086650793
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -26,8 +26,12 @@ let
>            # Use a settings module in dataDir, to avoid having to rebuild the package
>            # when user changes settings.
>            makeWrapperArgs = (old.makeWrapperArgs or [ ]) ++ [
> -            "--set PYTHONPATH  \"${settingsDir}\""
> -            "--set DJANGO_SETTINGS_MODULE \"settings\""
> +            "--set"
> +            "PYTHONPATH"
> +            "${settingsDir}"

```suggestion
            settingsDir
```
