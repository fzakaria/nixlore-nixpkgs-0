From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imaginepp: init at 6.0.0
Date: Fri, 24 Oct 2025 09:21:40 +0000
Message-ID: <455181.patch.efe01556ea68@nixpkgs.nixlore.dev>
In-Reply-To: <455181@nixpkgs.nixlore.dev>
References: <455181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455181/commits/efe01556ea68430ae89c19a86abab3021fd77172
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imaginepp/package.nix | 39 +++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/im/imaginepp/package.nix

diff --git a/pkgs/by-name/im/imaginepp/package.nix b/pkgs/by-name/im/imaginepp/package.nix
new file mode 100644
index 000000000000..71f29ffa16e5
--- /dev/null
+++ b/pkgs/by-name/im/imaginepp/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  doxygen,
+  qt6,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "imaginepp";
+  version = "6.0.0";
+
+  src = fetchurl {
+    url = "https://imagine.enpc.fr/~monasse/Imagine++/downloads/ImaginePP-${version}-Source.tar.gz";
+    hash = "sha256-EYcvDNi9SJQgYmql4mXK2uMBegZ8XP3UKMKcLBLleKY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+  ];
+
+  postBuild = ''
+    (cd Doc; doxygen)
+  '';
+
+  meta = {
+    description = "Set of libraries developed at the Imagine group (http://imagine.enpc.fr)";
+    homepage = "https://imagine.enpc.fr/~monasse/Imagine++/";
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+    platforms = lib.platforms.all;
+  };
+}
