From: "enk-it" <gladysh.danil@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cxxmatrix: init at 0-unstable-2024-06-17
Date: Wed, 16 Jul 2025 16:47:36 +0000
Message-ID: <425836.patch.93f3f912bf07@nixpkgs.nixlore.dev>
In-Reply-To: <425836@nixpkgs.nixlore.dev>
References: <425836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425836/commits/93f3f912bf071af4bb9c7f3f383fa8e22b895514
X-GitHub-Login: enk-it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cx/cxxmatrix/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/cx/cxxmatrix/package.nix

diff --git a/pkgs/by-name/cx/cxxmatrix/package.nix b/pkgs/by-name/cx/cxxmatrix/package.nix
new file mode 100644
index 000000000000..d3cd9149c66d
--- /dev/null
+++ b/pkgs/by-name/cx/cxxmatrix/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gawk,
+}:
+
+stdenv.mkDerivation {
+  pname = "cxxmatrix";
+  version = "0-unstable-2024-06-17";
+
+  src = fetchFromGitHub {
+    owner = "akinomyoga";
+    repo = "cxxmatrix";
+    rev = "c8d4ecfb8b6c22bb93f3e10a9d203209ba193591";
+    hash = "sha256-5f0frZc5okqBhSU5wuv33DflvK9enBjmTSaUviaAFGo=";
+  };
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  buildInputs = [ gawk ];
+
+  meta = {
+    description = "C++ Matrix: The Matrix Reloaded in Terminals (Number falls, Banners, Matrix rains, Conway's Game of Life and Mandelbrot set)";
+    homepage = "https://github.com/akinomyoga/cxxmatrix";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ enk-it ];
+    platforms = lib.platforms.all;
+  };
+}
