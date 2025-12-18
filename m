From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 258.3 -> 259
Date: Thu, 18 Dec 2025 12:50:58 +0000
Message-ID: <472008.rc2630947359@nixpkgs.nixlore.dev>
In-Reply-To: <472008.patch.1ff4f6ef8a88@nixpkgs.nixlore.dev>
References: <472008@nixpkgs.nixlore.dev> <472008.patch.1ff4f6ef8a88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472008#discussion_r2630947359
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0008-localectl-use-etc-X11-xkb-for-list-x11.patch b/pkgs/os-specific/linux/systemd/0008-localectl-use-etc-X11-xkb-for-list-x11.patch
> @@ -10,15 +10,15 @@ NixOS has an option to link the xkb data files to /etc/X11, but not to
> [...]
>   
> --        f = fopen("/usr/share/X11/xkb/rules/base.lst", "re");
> -+        f = fopen("/etc/X11/xkb/rules/base.lst", "re");
> -         if (!f)
> -                 return log_error_errno(errno, "Failed to open keyboard mapping list: %m");
> +         if (!cached)
> +-                cached = secure_getenv("SYSTEMD_XKB_DIRECTORY") ?: "/usr/share/X11/xkb";
> ++                cached = secure_getenv("SYSTEMD_XKB_DIRECTORY") ?: "/etc/X11/xkb";

I think this might mean we can drop this patch by `wrapProgram`'ing `localectl`
