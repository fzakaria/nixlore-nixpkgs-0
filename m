From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: avoid crashing when fds are closed by using `log::`
Date: Thu, 26 Mar 2026 10:19:28 +0000
Message-ID: <503032.rc2993798566@nixpkgs.nixlore.dev>
In-Reply-To: <503032.patch.03052ec0e5a1@nixpkgs.nixlore.dev>
References: <503032@nixpkgs.nixlore.dev> <503032.patch.03052ec0e5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503032#discussion_r2993798566
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -2024,7 +2022,7 @@ won't take effect until you reboot the system.
>              toplevel.display()
>          );
>      } else {
> -        log::error!(
> +        log::warn!(

```suggestion
        log::error!(
```

Seems like an error, right? Why do we downgrade to a warning?
