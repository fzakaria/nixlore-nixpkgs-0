From: "archbox" <arch@arch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] apophenia: init at 1.0 (by-name)
Date: Sat, 06 Sep 2025 08:35:35 +0000
Message-ID: <440621.patch.44118d7a9ea1@nixpkgs.nixlore.dev>
In-Reply-To: <440621@nixpkgs.nixlore.dev>
References: <440621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440621/commits/44118d7a9ea165525de2c927f20ce53bc6efb0a9
X-GitHub-Login: perihelion00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apophenia/package.nix         | 55 +++++++++++++++++++
 .../libraries/apophenia/default.nix           | 55 -------------------
 2 files changed, 55 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/ap/apophenia/package.nix
 delete mode 100644 pkgs/development/libraries/apophenia/default.nix

diff --git a/pkgs/by-name/ap/apophenia/package.nix b/pkgs/by-name/ap/apophenia/package.nix
new file mode 100644
index 000000000000..56217e447842
--- /dev/null
+++ b/pkgs/by-name/ap/apophenia/package.nix
@@ -0,0 +1,55 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  gsl,
+  sqlite,
+  lib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "apophenia";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "b-k";
+    repo = "Apophenia";
+    rev = "pkg";
+    sha256 = "1rqz3chdjn98biijl3hyyall9pcbpf2hnkfmaq00k6ddd4g23paw";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    gsl.dev
+    sqlite.dev
+  ];
+  propagatedBuildInputs = [
+    gsl.dev
+    sqlite.dev
+  ];
+
+  enableParallelBuilding = true;
+
+  configurePhase = ''./configure --prefix=$out'';
+  buildPhase = "make";
+  installPhase = ''
+    make install
+
+    # Ensure callers get our include dir
+    if grep -q '^Cflags:[[:space:]]*$' "$out/lib/pkgconfig/apophenia.pc"; then
+      sed -i "s|^Cflags:.*$|Cflags: -I$out/include|" "$out/lib/pkgconfig/apophenia.pc"
+    fi
+
+    # Vendor dep .pc files so Requires: resolves without extra env
+    ln -sf ${gsl.dev}/lib/pkgconfig/gsl.pc        "$out/lib/pkgconfig/gsl.pc"
+    ln -sf ${sqlite.dev}/lib/pkgconfig/sqlite3.pc "$out/lib/pkgconfig/sqlite3.pc"
+  '';
+
+  meta = with lib; {
+    description = "Apophenia statistical C library (pkg branch)";
+    homepage = "http://apophenia.info/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ perihelion ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/apophenia/default.nix b/pkgs/development/libraries/apophenia/default.nix
deleted file mode 100644
index 56217e447842..000000000000
--- a/pkgs/development/libraries/apophenia/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  gsl,
-  sqlite,
-  lib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "apophenia";
-  version = "1.0";
-
-  src = fetchFromGitHub {
-    owner = "b-k";
-    repo = "Apophenia";
-    rev = "pkg";
-    sha256 = "1rqz3chdjn98biijl3hyyall9pcbpf2hnkfmaq00k6ddd4g23paw";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    gsl.dev
-    sqlite.dev
-  ];
-  propagatedBuildInputs = [
-    gsl.dev
-    sqlite.dev
-  ];
-
-  enableParallelBuilding = true;
-
-  configurePhase = ''./configure --prefix=$out'';
-  buildPhase = "make";
-  installPhase = ''
-    make install
-
-    # Ensure callers get our include dir
-    if grep -q '^Cflags:[[:space:]]*$' "$out/lib/pkgconfig/apophenia.pc"; then
-      sed -i "s|^Cflags:.*$|Cflags: -I$out/include|" "$out/lib/pkgconfig/apophenia.pc"
-    fi
-
-    # Vendor dep .pc files so Requires: resolves without extra env
-    ln -sf ${gsl.dev}/lib/pkgconfig/gsl.pc        "$out/lib/pkgconfig/gsl.pc"
-    ln -sf ${sqlite.dev}/lib/pkgconfig/sqlite3.pc "$out/lib/pkgconfig/sqlite3.pc"
-  '';
-
-  meta = with lib; {
-    description = "Apophenia statistical C library (pkg branch)";
-    homepage = "http://apophenia.info/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ perihelion ];
-    platforms = platforms.linux;
-  };
-}
