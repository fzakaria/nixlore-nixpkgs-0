From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyfuse3: Fix cross-compilation
Date: Thu, 09 Jul 2026 12:35:00 +0000
Message-ID: <524083.rc3551601430@nixpkgs.nixlore.dev>
In-Reply-To: <524083.rc3307962307@nixpkgs.nixlore.dev>
References: <524083@nixpkgs.nixlore.dev> <524083.rc3307962307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524083#discussion_r3551601430
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfuse3/pkgconfig_cross.patch b/pkgs/development/python-modules/pyfuse3/pkgconfig_cross.patch
> @@ -0,0 +1,27 @@
> +--- a/util/build_backend.py
> ++++ b/util/build_backend.py
> +@@ -15,11 +15,13 @@
> + def pkg_config(pkg, cflags=True, ldflags=False, min_ver=None):
> +     """Frontend to pkg-config"""
> + 
> ++    PKG_CONFIG = os.environ.get('PKG_CONFIG', 'pkg-config').split()

sometimes PKG_CONFIG can be set to more than just the binary name, including additional params. for subprocess we need to feed this as list
