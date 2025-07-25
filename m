From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xvfb: make dri-pkgconfig-stub conditional
Date: Fri, 25 Jul 2025 11:40:11 +0000
Message-ID: <428291.c3117474886@nixpkgs.nixlore.dev>
In-Reply-To: <428291@nixpkgs.nixlore.dev>
References: <428291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428291#issuecomment-3117474886
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, this still won't fix inkscape *build* on darwin, which is a channel blocker:
```
error: builder for '/nix/store/qf8qcynp6w1g4jnp6h9d1kzlj28qsxbm-xorg-server-21.1.18.drv' failed with exit code 1;
       last 25 log lines:
       > checking for libsystemd >= 209... no
       > checking for libsystemd-daemon... no
       > checking for libudev >= 143... no
       > checking for dbus-1 >= 1.0... no
       > checking for hal... no
       > checking for glibc...... no
       > checking for clock_gettime... yes
       > checking for a useful monotonic clock ...... yes
       > checking whether to track client ids... yes
       > checking for dri2proto >= 2.8... yes
       > checking for dri3proto >= 1.2... yes
       > checking for sigaction... yes
       > checking for xshmfence >= 1.1... yes
       > checking for x11... yes
       > checking for glproto >= 1.4.17 gl >= 1.2... no
       > configure: error: Package requirements (glproto >= 1.4.17 gl >= 1.2) were not met:
       >
       > No package 'gl' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables GL_CFLAGS
       > and GL_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/qf8qcynp6w1g4jnp6h9d1kzlj28qsxbm-xorg-server-21.1.18.drv'.
error: 1 dependencies of derivation '/nix/store/rdrpj52q7gp8srwmh7r1j36i2ffd2k22-libxkbcommon-1.10.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vp4vgx51nrk3b1fwas1ynbqlvmy6cl29-gtk+3-3.24.49.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r4f15nmwyp18yi656lfnbq6qs5gaw1ka-gtk-mac-integration-3.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8nlsvc21rsa1s0fxdf5li04684z1jhiz-python3.13-inkex-1.4.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vf68r00124xn9ngrxsmjk2aq7wna3zl9-inkscape-1.4.2.drv' failed to build
```
