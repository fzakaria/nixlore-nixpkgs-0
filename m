From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-functional-tests: nix fmt
Date: Thu, 09 Apr 2026 10:44:09 +0000
Message-ID: <508281.patch.d691a9929e18@nixpkgs.nixlore.dev>
In-Reply-To: <508281@nixpkgs.nixlore.dev>
References: <508281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508281/commits/d691a9929e1810e30d9a350c76433830d227d63d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nix/modular/tests/functional/package.nix  | 133 +++++++++---------
 1 file changed, 65 insertions(+), 68 deletions(-)

diff --git a/pkgs/tools/package-management/nix/modular/tests/functional/package.nix b/pkgs/tools/package-management/nix/modular/tests/functional/package.nix
index 67de37a05de1..e1afd7fa0133 100644
--- a/pkgs/tools/package-management/nix/modular/tests/functional/package.nix
+++ b/pkgs/tools/package-management/nix/modular/tests/functional/package.nix
@@ -28,74 +28,71 @@
   test-daemon ? null,
 }:
 
-mkMesonDerivation (
-  finalAttrs:
-  {
-    inherit pname version;
-
-    workDir = ./.;
-
-    nativeBuildInputs = [
-      meson
-      ninja
-      pkg-config
-
-      jq
-      git
-      mercurial
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      # For various sandboxing tests that needs a statically-linked shell,
-      # etc.
-      busybox-sandbox-shell
-      # For Overlay FS tests need `mount`, `umount`, and `unshare`.
-      # For `script` command (ensuring a TTY)
-      # TODO use `unixtools` to be precise over which executables instead?
-      util-linux
-    ]
-    ++ [
-      nix-cli
-    ];
-
-    buildInputs = [
-      nix-store
-      nix-expr
-    ];
-
-    env = lib.optionalAttrs (test-daemon != null) {
-      NIX_DAEMON_PACKAGE = test-daemon;
-      _NIX_TEST_CLIENT_VERSION = nix-cli.version;
-    };
-
-    preConfigure =
-      # TEMP hack for Meson before make is gone, where
-      # `src/nix-functional-tests` is during the transition a symlink and
-      # not the actual directory directory.
-      ''
-        cd $(readlink -e $PWD)
-        echo $PWD | grep tests/functional
-      '';
-
-    # `toml11` upgrade causes these to fail in 2.32+: https://github.com/NixOS/nixpkgs/pull/442682
-    # Remove when that PR lands in master.
-    ${if lib.versionAtLeast (lib.versions.majorMinor version) "2.32" then "preCheck" else null} =
-      lib.optionalString (lib.versionOlder toml11.version "4.0") ''
-        rm -f ../lang/eval-fail-fromTOML-{over,under}flow*
-      '';
-
-    mesonCheckFlags = [
-      "--print-errorlogs"
-    ];
-
-    doCheck = true;
-
-    installPhase = ''
-      mkdir $out
+mkMesonDerivation (finalAttrs: {
+  inherit pname version;
+
+  workDir = ./.;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+
+    jq
+    git
+    mercurial
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    # For various sandboxing tests that needs a statically-linked shell,
+    # etc.
+    busybox-sandbox-shell
+    # For Overlay FS tests need `mount`, `umount`, and `unshare`.
+    # For `script` command (ensuring a TTY)
+    # TODO use `unixtools` to be precise over which executables instead?
+    util-linux
+  ]
+  ++ [
+    nix-cli
+  ];
+
+  buildInputs = [
+    nix-store
+    nix-expr
+  ];
+
+  env = lib.optionalAttrs (test-daemon != null) {
+    NIX_DAEMON_PACKAGE = test-daemon;
+    _NIX_TEST_CLIENT_VERSION = nix-cli.version;
+  };
+
+  preConfigure =
+    # TEMP hack for Meson before make is gone, where
+    # `src/nix-functional-tests` is during the transition a symlink and
+    # not the actual directory directory.
+    ''
+      cd $(readlink -e $PWD)
+      echo $PWD | grep tests/functional
     '';
 
-    meta = {
-      platforms = lib.platforms.unix;
-    };
+  # `toml11` upgrade causes these to fail in 2.32+: https://github.com/NixOS/nixpkgs/pull/442682
+  # Remove when that PR lands in master.
+  ${if lib.versionAtLeast (lib.versions.majorMinor version) "2.32" then "preCheck" else null} =
+    lib.optionalString (lib.versionOlder toml11.version "4.0") ''
+      rm -f ../lang/eval-fail-fromTOML-{over,under}flow*
+    '';
+
+  mesonCheckFlags = [
+    "--print-errorlogs"
+  ];
+
+  doCheck = true;
+
+  installPhase = ''
+    mkdir $out
+  '';
+
+  meta = {
+    platforms = lib.platforms.unix;
+  };
 
-  }
-)
+})
