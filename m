From: "Nathaniel Wesley Filardo" <nwfilardo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gkermit: init at 2.01
Date: Mon, 05 Jan 2026 03:20:40 +0000
Message-ID: <477027.patch.8c669fad1e00@nixpkgs.nixlore.dev>
In-Reply-To: <477027@nixpkgs.nixlore.dev>
References: <477027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477027/commits/8c669fad1e00cbcdde8a8269f95db71bc82653a7
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gk/gkermit/package.nix | 41 +++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/gk/gkermit/package.nix

diff --git a/pkgs/by-name/gk/gkermit/package.nix b/pkgs/by-name/gk/gkermit/package.nix
new file mode 100644
index 000000000000..c9dedf277532
--- /dev/null
+++ b/pkgs/by-name/gk/gkermit/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+
+  buildPackages,
+}:
+
+stdenv.mkDerivation {
+  pname = "gkermit";
+  version = "2.01";
+
+  src = fetchzip {
+    url = "https://www.kermitproject.org/ftp/kermit/archives/gku201.tar.gz";
+    hash = "sha256-wf7zoMgNkXU7jmjixVHn6QTxzAjAH81Mty1btS3/XVo=";
+    stripRoot = false;
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    ${lib.getExe buildPackages.stdenv.cc} -DPOSIX -o gwart gwart.c
+    ./gwart gproto.w gproto.c
+    ${lib.getExe stdenv.cc} -DPOSIX -DNEEDUNISTD -o gkermit \
+      gproto.c gkermit.c gunixio.c gcmdline.c
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm555 gkermit -t $out/bin
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Columbia GPL Kermit file transfer implementation";
+    homepage = "https://www.kermitproject.org/gkermit.html";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ nwf ];
+  };
+}
