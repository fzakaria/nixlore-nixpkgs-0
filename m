From: "thtrf" <r3769.tv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wails: move to by-name
Date: Mon, 21 Jul 2025 09:16:57 +0000
Message-ID: <427099.patch.dce17d8f828c@nixpkgs.nixlore.dev>
In-Reply-To: <427099@nixpkgs.nixlore.dev>
References: <427099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427099/commits/dce17d8f828cddf2aa86d22778687ff330ce604c
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wails/package.nix        | 94 ++++++++++++++++++++++++
 pkgs/development/tools/wails/default.nix | 94 ------------------------
 pkgs/top-level/all-packages.nix          |  4 -
 3 files changed, 94 insertions(+), 98 deletions(-)
 create mode 100644 pkgs/by-name/wa/wails/package.nix
 delete mode 100644 pkgs/development/tools/wails/default.nix

diff --git a/pkgs/by-name/wa/wails/package.nix b/pkgs/by-name/wa/wails/package.nix
new file mode 100644
index 000000000000..674281f43885
--- /dev/null
+++ b/pkgs/by-name/wa/wails/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  go,
+  nodejs,
+  zlib,
+  # Linux specific dependencies
+  gtk3,
+  webkitgtk_4_0,
+}:
+
+buildGoModule rec {
+  pname = "wails";
+  version = "2.10.1";
+
+  src =
+    fetchFromGitHub {
+      owner = "wailsapp";
+      repo = "wails";
+      tag = "v${version}";
+      hash = "sha256-PLlr2iBvYwJBvozQGvM68Xp3ts7Pt75hGhNZmMhNqbI=";
+    }
+    + "/v2";
+
+  vendorHash = "sha256-7f7QJv2PM7/CG30bWSDP4+wuhi5Aa9rXT5voHm+QivE=";
+
+  proxyVendor = true;
+
+  subPackages = [ "cmd/wails" ];
+
+  # These packages are needed to build wails
+  # and will also need to be used when building a wails app.
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  # Wails apps are built with Go, so we need to be able to
+  # add it in propagatedBuildInputs.
+  allowGoReference = true;
+
+  # Following packages are required when wails used as a builder.
+  propagatedBuildInputs = [
+    pkg-config
+    go
+    stdenv.cc
+    nodejs
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    gtk3
+    webkitgtk_4_0
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  # As Wails calls a compiler, certain apps and libraries need to be made available.
+  postFixup = ''
+    wrapProgram $out/bin/wails \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          pkg-config
+          go
+          stdenv.cc
+          nodejs
+        ]
+      } \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath (
+          lib.optionals stdenv.hostPlatform.isLinux [
+            gtk3
+            webkitgtk_4_0
+          ]
+        )
+      }" \
+      --set PKG_CONFIG_PATH "$PKG_CONFIG_PATH" \
+      --set CGO_LDFLAGS "-L${lib.makeLibraryPath [ zlib ]}"
+  '';
+
+  meta = {
+    description = "Build applications using Go + HTML + CSS + JS";
+    homepage = "https://wails.io";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "wails";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/wails/default.nix b/pkgs/development/tools/wails/default.nix
deleted file mode 100644
index 674281f43885..000000000000
--- a/pkgs/development/tools/wails/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  pkg-config,
-  makeWrapper,
-  go,
-  nodejs,
-  zlib,
-  # Linux specific dependencies
-  gtk3,
-  webkitgtk_4_0,
-}:
-
-buildGoModule rec {
-  pname = "wails";
-  version = "2.10.1";
-
-  src =
-    fetchFromGitHub {
-      owner = "wailsapp";
-      repo = "wails";
-      tag = "v${version}";
-      hash = "sha256-PLlr2iBvYwJBvozQGvM68Xp3ts7Pt75hGhNZmMhNqbI=";
-    }
-    + "/v2";
-
-  vendorHash = "sha256-7f7QJv2PM7/CG30bWSDP4+wuhi5Aa9rXT5voHm+QivE=";
-
-  proxyVendor = true;
-
-  subPackages = [ "cmd/wails" ];
-
-  # These packages are needed to build wails
-  # and will also need to be used when building a wails app.
-  nativeBuildInputs = [
-    pkg-config
-    makeWrapper
-  ];
-
-  # Wails apps are built with Go, so we need to be able to
-  # add it in propagatedBuildInputs.
-  allowGoReference = true;
-
-  # Following packages are required when wails used as a builder.
-  propagatedBuildInputs = [
-    pkg-config
-    go
-    stdenv.cc
-    nodejs
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    gtk3
-    webkitgtk_4_0
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  # As Wails calls a compiler, certain apps and libraries need to be made available.
-  postFixup = ''
-    wrapProgram $out/bin/wails \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          pkg-config
-          go
-          stdenv.cc
-          nodejs
-        ]
-      } \
-      --prefix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath (
-          lib.optionals stdenv.hostPlatform.isLinux [
-            gtk3
-            webkitgtk_4_0
-          ]
-        )
-      }" \
-      --set PKG_CONFIG_PATH "$PKG_CONFIG_PATH" \
-      --set CGO_LDFLAGS "-L${lib.makeLibraryPath [ zlib ]}"
-  '';
-
-  meta = {
-    description = "Build applications using Go + HTML + CSS + JS";
-    homepage = "https://wails.io";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
-    mainProgram = "wails";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f9dad965964..640ff6c7667a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7587,10 +7587,6 @@ with pkgs;
 
   vcpkg-tool-unwrapped = vcpkg-tool.override { doWrap = false; };
 
-  wails = callPackage ../development/tools/wails {
-    stdenv = gccStdenv;
-  };
-
   whatstyle = callPackage ../development/tools/misc/whatstyle {
     inherit (llvmPackages) clang-unwrapped;
   };
