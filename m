From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: use Rust where possible
Date: Wed, 28 Jan 2026 01:40:09 +0000
Message-ID: <484324.rc2734502812@nixpkgs.nixlore.dev>
In-Reply-To: <484324.patch.5fbf35aed721@nixpkgs.nixlore.dev>
References: <484324@nixpkgs.nixlore.dev> <484324.patch.5fbf35aed721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484324#discussion_r2734502812
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -51,7 +51,7 @@
>    deterministic-host-uname, # trick Makefile into targeting the host platform when cross-compiling
>    doInstallCheck ? !stdenv.hostPlatform.isDarwin, # extremely slow on darwin
>    tests,
> -  rustSupport ? false,
> +  rustSupport ? null,

I think this just wants to be this:

```suggestion
  rustSupport ? lib.meta.availableOn stdenv.hostPlatform rustc,
```

The warn isn't useful to anyone but us, and annoying to boot.
