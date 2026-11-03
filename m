From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [RFC] darwin.mkAppleDerivation: reduce closure size, meson: add mesonMinimal, python3: add withZlib flag
Date: Tue, 03 Nov 2026 17:32:46 +0000
Message-ID: <582736.c6611008902@nixpkgs.nixlore.dev>
In-Reply-To: <582736@nixpkgs.nixlore.dev>
References: <582736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582736#issuecomment-6611008902
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In summary, with this PR changes to e.g. expat or sqlite shouldn't cause darwin stdenv rebuilds anymore.

Kyua depends on SQLite. I don’t think it’s possible to remove it from the bootstrap unless we change libiconv implementations (see https://github.com/NixOS/nixpkgs/pull/511070).

```shell
$ nix why-depends $(nix-instantiate . -A stdenv) $(nix-store -qR $(nix-instantiate . -A stdenv) | grep sqlite-3.54.0.drv)
/nix/store/12kq53sm6979v92qk08apnd5lganhq01-stdenv-darwin.drv
└───/nix/store/snw6r0q2hvnwlyk49s47l1m7kg33a004-libiconv-115.100.1.drv
    └───/nix/store/snc1kp1qcpvv4yi9lbik7iask32d0fvv-atf-0.23.drv
        └───/nix/store/z395ak07wwkafxrrf55cr86zk37idyag-kyua-0.13-unstable-2024-01-22.drv
            └───/nix/store/7plv81ci65vga5cw2spmch3z5r0x0ayf-sqlite-3.54.0.drv
```

The following diff, which relies on `withZlib` from https://github.com/NixOS/nixpkgs/pull/582740, reduces the number of paths built by 12. Both expat and re2c are gone. Python is still built only once.

```diff
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 80a4e9217a..c5b84a0180 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -567,7 +567,10 @@
         # the bootstrap. Remove this once that’s fixed.
         meson = super.meson.overrideAttrs { doInstallCheck = false; };

-        ninja = super.ninja.override { buildDocs = false; };
+        ninja = super.ninja.override {
+          buildDocs = false;
+          re2c = null; # Not needed to build Ninja.
+        };

         # pkg-config builds glib, which checks for `arpa/nameser.h` and fails to build if it can’t find it.
         # libresolv is normally propagated by the SDK, but propagation is disabled early in the bootstrap.
@@ -592,8 +595,10 @@
         python3-bootstrap = super.python3.override {
           self = self.python3-bootstrap;
           pythonAttr = "python3-bootstrap";
-          zstd = null; # Avoid infinite recursion due to zstd depending on libiconv, which depends on Python via Meson.
           enableLTO = false;
+          withMinimalDeps = true; # Avoid including deps that aren’t needed in the bootstrap.
+          withZlib = true; # Needed by pypaInstallHook to build Meson.
+          allowedReferenceNames = [ "bashNonInteractive" "zlib" ];
         };

         scons = super.scons.override { python3Packages = self.python3.pkgs; };
```

I haven’t confirmed the bootstrap actually builds yet. I just checked the output paths and grepped for expat and re2c.
