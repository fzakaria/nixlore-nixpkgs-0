From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lxd-image-server: fix makeWrapperArgs
Date: Sat, 24 Oct 2026 10:06:59 +0000
Message-ID: <578250.patch.10519ff08314@nixpkgs.nixlore.dev>
In-Reply-To: <578250@nixpkgs.nixlore.dev>
References: <578250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578250/commits/10519ff0831479cc908401783b907c580157f167
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxd-image-server/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lx/lxd-image-server/package.nix b/pkgs/by-name/lx/lxd-image-server/package.nix
index 3a7503521fcb..032da9076500 100644
--- a/pkgs/by-name/lx/lxd-image-server/package.nix
+++ b/pkgs/by-name/lx/lxd-image-server/package.nix
@@ -39,12 +39,13 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   makeWrapperArgs = [
-    ''--prefix PATH ':' "${
-      lib.makeBinPath [
-        openssl
-        rsync
-      ]
-    }"''
+    "--prefix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath [
+      openssl
+      rsync
+    ]}"
   ];
 
   doCheck = false;
