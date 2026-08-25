From: "timow" <timow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plwm: init at 0.5
Date: Tue, 25 Aug 2026 20:30:10 +0000
Message-ID: <425585.rc3857067984@nixpkgs.nixlore.dev>
In-Reply-To: <425585.rc3813867321@nixpkgs.nixlore.dev>
References: <425585@nixpkgs.nixlore.dev> <425585.rc3813867321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425585#discussion_r3857067984
X-GitHub-Login: timow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plwm/003-gcc-pragma-ignore-cast-error.patch b/pkgs/by-name/pl/plwm/003-gcc-pragma-ignore-cast-error.patch
> @@ -0,0 +1,31 @@
> [...]
> +--- a/src/plx.c
> ++++ b/src/plx.c
> +@@ -113,6 +113,8 @@ static int xerrordummy(const Display *dpy, const XErrorEvent *ee); /* copied fro
> + 
> + static int rr_event_base = -1;
> + 
> ++#pragma GCC diagnostic ignored "-Wpedantic" /* ISO C forbids initialization between function pointer and 'void *' */
> ++#pragma GCC diagnostic push                 /* but pl_function_t is void* which we must use to pass our callbacks */

The pragma-based approach contains the suppression of the diagnostic to the particular place in the source code where it is needed. If I am not mistaken, doing this via NIX_CFLAGS_COMPILE would suppress the diagnostic, at least, for the complete C file.

Also, the pragma-based approach is ported from upstream.

Hence, I would prefer to keep the pragma-based approach.
