From: =?utf-8?q?S=C3=A9bastien_Bariteau?= <numkem@numke.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recoll-kio: init at ${recoll.version}
Date: Mon, 13 Jul 2026 14:05:12 +0000
Message-ID: <541463.patch.aae8cda0c302@nixpkgs.nixlore.dev>
In-Reply-To: <541463@nixpkgs.nixlore.dev>
References: <541463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541463/commits/aae8cda0c3029700b146166d9e267a99c1f3f884
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The KIO working is already in the recoll source but just isn't built by
default. This package uses the recoll source and version so it stays
consistent.
---
 pkgs/by-name/re/recoll-kio/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/re/recoll-kio/package.nix

diff --git a/pkgs/by-name/re/recoll-kio/package.nix b/pkgs/by-name/re/recoll-kio/package.nix
new file mode 100644
index 000000000000..fbb87cb18230
--- /dev/null
+++ b/pkgs/by-name/re/recoll-kio/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  kdePackages,
+  recoll,
+  xapian,
+}:
+
+stdenv.mkDerivation {
+  pname = "recoll-kio";
+  version = recoll.version;
+
+  src = recoll.src;
+
+  strictDeps = true;
+  buildInputs = [
+    kdePackages.kio
+    recoll
+    xapian
+  ];
+
+  postPatch = ''
+    cp ./kde/kioslave/kio_recoll/CMakeLists-KF6.txt ./kde/kioslave/kio_recoll/CMakeLists.txt
+  '';
+
+  dontWrapQtApps = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeDir = "../kde/kioslave/kio_recoll";
+
+  __structuredAttrs = true;
+  meta = {
+    homepage = recoll.meta.homepage;
+    description = "Plasma KIO worker for recoll";
+    license = recoll.meta.license;
+    maintainers = with lib.maintainers; [ numkem ];
+    platforms = lib.platforms.linux;
+  };
+}
