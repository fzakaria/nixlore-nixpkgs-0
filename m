From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] backintime-qt: don't inherit `meta`
Date: Sun, 14 Jun 2026 16:49:30 +0000
Message-ID: <531716.patch.0e99d67346ae@nixpkgs.nixlore.dev>
In-Reply-To: <531716@nixpkgs.nixlore.dev>
References: <531716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531716/commits/0e99d67346ae2ca90cfdd9ac01918f31876919ac
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backintime-qt/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/backintime-qt/package.nix b/pkgs/by-name/ba/backintime-qt/package.nix
index 52a2ff52452a..d3336c2183c6 100644
--- a/pkgs/by-name/ba/backintime-qt/package.nix
+++ b/pkgs/by-name/ba/backintime-qt/package.nix
@@ -49,7 +49,6 @@ stdenv.mkDerivation {
     version
     src
     installFlags
-    meta
     dontAddPrefix
     ;
 
@@ -105,4 +104,15 @@ stdenv.mkDerivation {
     wrapProgram "$out/bin/backintime-qt_polkit" \
       --prefix PATH : "${lib.getBin polkit}/bin:$PATH"
   '';
+
+  meta = {
+    inherit (backintime-common.meta)
+      homepage
+      description
+      license
+      maintainers
+      platforms
+      longDescription
+      ;
+  };
 }
