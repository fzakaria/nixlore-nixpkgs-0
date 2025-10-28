From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xterm: extend meta, use finalAttrs
Date: Tue, 28 Oct 2025 19:45:18 +0000
Message-ID: <456542.rc2470843108@nixpkgs.nixlore.dev>
In-Reply-To: <456542.patch.8813707dd775@nixpkgs.nixlore.dev>
References: <456542@nixpkgs.nixlore.dev> <456542.patch.8813707dd775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456542#discussion_r2470843108
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
> @@ -12,16 +12,20 @@
>    pkgsCross,
>    gitUpdater,
>    enableDecLocator ? true,
> +  gnused,
> +  gawk,
> +  glibc,
> +  bashNonInteractive,

or should I turn this into
```suggestion
  bashNonInteractive,
  bash ? bashNonInteractive,
```
and use plain `bash` everywhere else for a bit more elegant overridability?

upd: nah i won't
