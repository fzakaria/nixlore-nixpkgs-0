From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v4l-utils: fix cross-compilation
Date: Sun, 03 Aug 2025 15:50:01 +0000
Message-ID: <429900.rc2250027466@nixpkgs.nixlore.dev>
In-Reply-To: <429900.rc2249993482@nixpkgs.nixlore.dev>
References: <429900@nixpkgs.nixlore.dev> <429900.rc2249993482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429900#discussion_r2250027466
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/v4l-utils/default.nix b/pkgs/os-specific/linux/v4l-utils/default.nix
> @@ -19,10 +19,10 @@
>    withUtils ? true,
>    withGUI ? true,
>    alsa-lib,
> -  qt5compat,
> -  qtbase,
>    libGLU,
> -  wrapQtAppsHook,
> +  qt6Packages,

@bjornfor  It already qt6, I just streamlined it to plain callPackages (it correct if I remember right, and allow move to `by-name` hierarchy in future)
```
-   v4l-utils = qt6.callPackage ../os-specific/linux/v4l-utils { };
+   v4l-utils = callPackage ../os-specific/linux/v4l-utils { };
```
