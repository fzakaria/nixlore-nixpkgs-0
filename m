From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.qtile: enable (most) tests
Date: Mon, 23 Mar 2026 15:12:25 +0000
Message-ID: <502350.rc2975695513@nixpkgs.nixlore.dev>
In-Reply-To: <502350.patch.8a98cf6627f1@nixpkgs.nixlore.dev>
References: <502350@nixpkgs.nixlore.dev> <502350.patch.8a98cf6627f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502350#discussion_r2975695513
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
> @@ -105,7 +119,71 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    "test_statusnotifier_left_click_vertical_bar"
> +    "test_default_device"
> +
> +    # PermissionError: [Errno 13] Permission denied: '/var'
> +    "test_thermal_zone_getting_value"
> +
> +    # xcffib.ConnectionException
> +    "test_urgent_hook_fire"

Here too. Please write:


```suggestion
    # Probably won't work in the Nix sandbox due to `xcffib.ConnectionException`
    "test_urgent_hook_fire"
```
