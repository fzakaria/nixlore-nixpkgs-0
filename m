From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I can't launch XSane from Gimp
Date: Sat, 28 Feb 2026 15:55:26 +0000
Message-ID: <490786.c3977343087@nixpkgs.nixlore.dev>
In-Reply-To: <490786@nixpkgs.nixlore.dev>
References: <490786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490786#issuecomment-3977343087
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look at the build log, you can see it is disabled:


```
****************************************************************
*                                                              *
* XSANE configure status:                                      *
* -----------------------                                      *
* - NLS activated (external)                                   *
* - GIMP plugin  deactivated                                   *
```

and looking a bit above, it turns out that it is [looking for `gimp-2.0`](https://gitlab.com/sane-project/frontend/xsane/-/blob/0.999/configure.in?ref_type=tags#L175), while we only have `gimp-3.0`:

```
checking for GIMP - version >= 1.3.23... Package gimp-2.0 was not found in the pkg-config search path.
Perhaps you should add the directory containing `gimp-2.0.pc'
to the PKG_CONFIG_PATH environment variable
No package 'gimp-2.0' found
Package gimpui-2.0 was not found in the pkg-config search path.
Perhaps you should add the directory containing `gimpui-2.0.pc'
to the PKG_CONFIG_PATH environment variable
No package 'gimpui-2.0' found

*** Could not run GIMP test program, checking why...
*** The test program failed to compile or link. See the file config.log for the
*** exact error that occured. This usually means GIMP is incorrectly installed.
*** When gimp-2.0 is not installed but gimp-1.x is installed then you can
*** ignore this error message.
checking for pkg-config... (cached) /nix/store/1nv3i8mpypy3d516f4pd95m0w72r73jy-pkg-config-wrapper-0.29.2/bin/pkg-config
checking for GTK+ - version >= 2.0.0... yes (version 2.24.33)
checking for gimp-config... no
checking for gimptool... /nix/store/3bv2p64wsj1q65kzw6ppxgs0cdb46qnb-gimp-3.0.8/bin/gimptool
Package gtk+-3.0 was not found in the pkg-config search path.
Perhaps you should add the directory containing `gtk+-3.0.pc'
to the PKG_CONFIG_PATH environment variable
Package 'gtk+-3.0', required by 'gimpui-3.0', not found
No output from 'pkg-config --cflags gimpui-3.0'
Package gtk+-3.0 was not found in the pkg-config search path.
Perhaps you should add the directory containing `gtk+-3.0.pc'
to the PKG_CONFIG_PATH environment variable
Package 'gtk+-3.0', required by 'gimpui-3.0', not found
No output from 'pkg-config --libs gimpui-3.0'
checking for GIMP - version >= 1.0.0... no

*** Could not run GIMP test program, checking why...
```

also, if it was supported, you could have just used:

```nix
pkgs.gimp-with-plugins.override { plugins = [ pkgs.gimpPlugins.xsane ]; }
```
