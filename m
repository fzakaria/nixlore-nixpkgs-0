From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Mon, 16 Mar 2026 15:53:27 +0000
Message-ID: <485812.rc2941299408@nixpkgs.nixlore.dev>
In-Reply-To: <485812.patch.a0b297630fb1@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev> <485812.patch.a0b297630fb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#discussion_r2941299408
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
> @@ -45,27 +48,32 @@ let
> [...]
> -    hash = "sha256-P2boCbGB66X8LB4sZHGFO8lqHbv6F4kqGVMGBd9yKu0=";
> +    hash = "sha256-MoPwKb2ViEzWmnnNQsqT7uUra6zjfRbhVpcxmFORCYg=";
> +  };
> +
> +  gtk-protocols = fetchurl {
> +    url = "https://raw.githubusercontent.com/GNOME/gtk/refs/heads/main/gdk/wayland/protocol/gtk-shell.xml";
> +    hash = "sha256-o92IsnRtYv9oOa1Bg5BuOG1PhqQ1p9iJXW658HhsX9M=";
>    };

If this is required, this is not a fixed output... So please make this a fixed output.
```
error: build of '/nix/store/dq91hk1dlq7pagv34b92gvhbygxfzmlc-gtk-shell.xml.drv' on 'ssh-ng://builder@linux-builder' failed: hash mismatch in fixed-output derivation '/nix/store/dq91hk1dlq7pagv34b92gvhbygxfzmlc-gtk-shell.xml.drv':
         specified: sha256-o92IsnRtYv9oOa1Bg5BuOG1PhqQ1p9iJXW658HhsX9M=
            got:    sha256-zCcXuiEYL2N4Q+WT96ouVDwdZVSohgU/QA2BkGlnZZ0=
error: Cannot build '/nix/store/dq91hk1dlq7pagv34b92gvhbygxfzmlc-gtk-shell.xml.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7p1ngs1f8zrxm498bsnrrzfrqsy85zki-gtk-shell.xml
```

This has nothing to do with the ant wrapper... As you stated in the [comment](https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4063494267), but it fails much before that.

**NOTE: I spent like 7-8 hours trying to debug/build this pr with nixpkgs-review...**
