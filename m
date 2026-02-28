From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite: disable tcl when unavailable
Date: Sat, 28 Feb 2026 23:28:42 +0000
Message-ID: <495349.patch.4e6a41ea8616@nixpkgs.nixlore.dev>
In-Reply-To: <495349@nixpkgs.nixlore.dev>
References: <495349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495349/commits/4e6a41ea861631e574a6a942ef1592bda7116b14
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sqlite/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 9c6d4d86828d..f723dfde60f0 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -82,7 +82,12 @@ stdenv.mkDerivation rec {
     "--bindir=${placeholder "bin"}/bin"
     "--includedir=${placeholder "dev"}/include"
     "--libdir=${placeholder "out"}/lib"
-    (if stdenv.hostPlatform.isStatic then "--disable-tcl" else "--with-tcl=${lib.getLib tcl}/lib")
+    (
+      if stdenv.hostPlatform.isStatic || !(lib.meta.availableOn stdenv.hostPlatform tcl) then
+        "--disable-tcl"
+      else
+        "--with-tcl=${lib.getLib tcl}/lib"
+    )
   ]
   ++ lib.optional (!interactive) "--disable-readline"
   # autosetup only looks up readline.h in predefined set of directories.
