From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arx-libertatis: migrate to by-name
Date: Fri, 14 Nov 2025 15:44:44 +0000
Message-ID: <461613.rc2527955593@nixpkgs.nixlore.dev>
In-Reply-To: <461613.patch.c306b3bc0dbe@nixpkgs.nixlore.dev>
References: <461613@nixpkgs.nixlore.dev> <461613.patch.c306b3bc0dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461613#discussion_r2527955593
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arx-libertatis/package.nix b/pkgs/by-name/ar/arx-libertatis/package.nix
> @@ -16,31 +16,20 @@
>    optipng,
>    imagemagick,
>    withCrashReporter ? !stdenv.hostPlatform.isDarwin,
> -  qtbase ? null,
> -  wrapQtAppsHook ? null,
> +  libsForQt5 ? null,
>    curl ? null,
>    gdb ? null,

The `gdb` parameter should not have a null default since it's required on Linux platforms (line 57). Either remove the `? null` or add validation that `gdb` is non-null when needed.
```suggestion
  gdb,
```
