From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: fix tests
Date: Thu, 25 Jun 2026 16:34:20 +0000
Message-ID: <534656.rc3476025881@nixpkgs.nixlore.dev>
In-Reply-To: <534656.rc3473683574@nixpkgs.nixlore.dev>
References: <534656@nixpkgs.nixlore.dev> <534656.rc3473683574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534656#discussion_r3476025881
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -221,60 +228,48 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        skip-testcase tar.tests "tar Symlinks and hardlinks coexist"
> +        # wget tests rely on network access, use simple-http-server instead
> +        simple-http-server --index &
> +        sed -i 's|http://www.google.com|http://127.0.0.1:8000|' wget/*
> +
> +        # /usr/bin is empty in the sandbox, so use /nix/store instead
> +        sed -i "s|/usr/bin|/nix/store|" cpio.tests
> +        sed -i "s/usr/nix/g" cpio.tests

It will just recreate the directory structure given an absolute path (`/nix/store`) inside a temp test dir (`cpio.testdir/nix/store`), and test this exact behavior. The actual contents of the nix store are never copied. In theory, any `/<dir>/<subdir>` pattern here would work.
