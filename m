From: "sjau" <no-replay@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] plocate: make default database path configurable
Date: Tue, 03 Nov 2026 15:46:04 +0000
Message-ID: <582728.patch.728c9cce34cd@nixpkgs.nixlore.dev>
In-Reply-To: <582728@nixpkgs.nixlore.dev>
References: <582728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582728/commits/728c9cce34cdb0aab124a43d26c8abcf137a76b1
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plocate/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plocate/package.nix b/pkgs/by-name/pl/plocate/package.nix
index ea9fd281e492..a3ba367ab84b 100644
--- a/pkgs/by-name/pl/plocate/package.nix
+++ b/pkgs/by-name/pl/plocate/package.nix
@@ -9,6 +9,8 @@
   systemd,
   liburing,
   zstd,
+  # Absolute path of the database that updatedb writes and plocate reads by default.
+  dbPath ? "/var/cache/locatedb",
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "plocate";
@@ -45,8 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [
     "-Dsystemunitdir=${placeholder "out"}/etc/systemd/system"
-    "-Dsharedstatedir=/var/cache"
-    "-Ddbpath=locatedb"
+    "-Dsharedstatedir=${builtins.dirOf dbPath}"
+    "-Ddbpath=${builtins.baseNameOf dbPath}"
   ];
 
   meta = {
