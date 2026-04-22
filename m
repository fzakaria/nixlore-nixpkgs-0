From: "Armel Cloarec" <armel@armelclo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] qrcodegen: add pkg-config .pc file
Date: Wed, 22 Apr 2026 20:20:23 +0000
Message-ID: <512512.patch.70a9cd660b98@nixpkgs.nixlore.dev>
In-Reply-To: <512512@nixpkgs.nixlore.dev>
References: <512512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512512/commits/70a9cd660b984ee062384221124d9be1f482e9a4
X-GitHub-Login: ArmelClo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qrcodegen/package.nix  | 6 ++++++
 pkgs/by-name/qr/qrcodegen/qrcodegen.pc | 9 +++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/qr/qrcodegen/qrcodegen.pc

diff --git a/pkgs/by-name/qr/qrcodegen/package.nix b/pkgs/by-name/qr/qrcodegen/package.nix
index 09c176cb98e8..67cd166ca256 100644
--- a/pkgs/by-name/qr/qrcodegen/package.nix
+++ b/pkgs/by-name/qr/qrcodegen/package.nix
@@ -38,6 +38,12 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dt $out/lib/ libqrcodegen.a
     install -Dt $out/include/qrcodegen/ qrcodegen.h
 
+    mkdir -p $out/lib/pkgconfig
+    substitute ${./qrcodegen.pc} $out/lib/pkgconfig/qrcodegen.pc \
+      --subst-var out \
+      --subst-var pname \
+      --subst-var version
+
     runHook postInstall
   '';
 
diff --git a/pkgs/by-name/qr/qrcodegen/qrcodegen.pc b/pkgs/by-name/qr/qrcodegen/qrcodegen.pc
new file mode 100644
index 000000000000..d59dd0945b2d
--- /dev/null
+++ b/pkgs/by-name/qr/qrcodegen/qrcodegen.pc
@@ -0,0 +1,9 @@
+prefix=@out@
+libdir=${prefix}/lib
+includedir=${prefix}/include
+
+Name: @pname@
+Description: High-quality QR Code generator library in many languages
+Version: @version@
+Cflags: -I${includedir}/qrcodegen
+Libs: -L${libdir} -lqrcodegen
