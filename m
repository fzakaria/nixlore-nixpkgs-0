From: "archbox" <arch@arch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apophenia: init at 1.0
Date: Sat, 06 Sep 2025 08:04:58 +0000
Message-ID: <440614.patch.b78ca20e10b6@nixpkgs.nixlore.dev>
In-Reply-To: <440614@nixpkgs.nixlore.dev>
References: <440614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440614/commits/b78ca20e10b69bd1f713c6f4f10a1960f21dd557
X-GitHub-Login: perihelion00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++
 .../libraries/apophenia/default.nix           | 55 +++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/libraries/apophenia/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 762e8f8f00c4..122e6e16eb65 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19873,6 +19873,11 @@
     github = "peret";
     githubId = 617977;
   };
+  perihelion = {
+    name = "perihelion";
+    github = "perihelion00";
+    githubId = 218501404;
+  };
   periklis = {
     email = "theopompos@gmail.com";
     github = "periklis";
diff --git a/pkgs/development/libraries/apophenia/default.nix b/pkgs/development/libraries/apophenia/default.nix
new file mode 100644
index 000000000000..56217e447842
--- /dev/null
+++ b/pkgs/development/libraries/apophenia/default.nix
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
