From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codebase-memory-mcp: move inline comment out of postPatch
Date: Thu, 10 Dec 2026 04:32:42 +0000
Message-ID: <600153.patch.23084df1a39d@nixpkgs.nixlore.dev>
In-Reply-To: <600153@nixpkgs.nixlore.dev>
References: <600153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600153/commits/23084df1a39dc0dfde1734f94954c9ae9be53360
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codebase-memory-mcp/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/codebase-memory-mcp/package.nix b/pkgs/by-name/co/codebase-memory-mcp/package.nix
index beba4a792302..1c0fcd9e5faf 100644
--- a/pkgs/by-name/co/codebase-memory-mcp/package.nix
+++ b/pkgs/by-name/co/codebase-memory-mcp/package.nix
@@ -28,11 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace Makefile.cbm \
       --replace-fail "npm ci &&" ""
 
-    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+    ${
       # Keep mimalloc available through its direct API, without interposing on libc.
-      substituteInPlace Makefile.cbm \
-        --replace-fail 'ifneq ($(filter yes,$(IS_MINGW) $(IS_LINUX)),)' 'ifneq ($(filter yes,$(IS_MINGW)),)'
-    ''}
+      lib.optionalString stdenv.hostPlatform.isLinux ''
+        substituteInPlace Makefile.cbm \
+          --replace-fail 'ifneq ($(filter yes,$(IS_MINGW) $(IS_LINUX)),)' 'ifneq ($(filter yes,$(IS_MINGW)),)'
+      ''
+    }
 
     patchShebangs scripts/embed-frontend.sh
   '';
