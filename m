From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] p3x-onenote: 2025.10.111 -> 2026.4.132, add update script
Date: Sun, 03 May 2026 12:59:38 +0000
Message-ID: <515671.rc3178144917@nixpkgs.nixlore.dev>
In-Reply-To: <515671.patch.c9ab9889a6e7@nixpkgs.nixlore.dev>
References: <515671@nixpkgs.nixlore.dev> <515671.patch.c9ab9889a6e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515671#discussion_r3178144917
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/p3/p3x-onenote/package.nix b/pkgs/by-name/p3/p3x-onenote/package.nix
> @@ -8,21 +8,21 @@
> [...]
>      {
> -      aarch64-linux = "sha256-sfnRzY+1flUdIM1ey9u00j9eiDa4u5bY/f3fupV+FKM=";
> -      armv7l-linux = "sha256-ZnFSJE1VmvqSKZHBsMtvBbypsbY35z9X5T4bYT0DytU=";
> -      x86_64-linux = "sha256-lgZjVVBWPloqMWX0oryNB0lxgmJCBqC7pp0AjeUMjQM=";
> +      aarch64-linux = onenote.hash.aarch64-linux;
> +      x86_64-linux = onenote.hash.x86_64-linux;
>      }
>      .${stdenv.hostPlatform.system};

Why not just
```nix
hash = onenote.hash.${stdenv.hostPlatform.system};
```
