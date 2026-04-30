From: "edef" <edef@edef.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tests/cc-wrapper/hardening: pieAlwaysEnabled passes on static now
Date: Thu, 30 Apr 2026 23:24:31 +0000
Message-ID: <515233.patch.5570bbad2f58@nixpkgs.nixlore.dev>
In-Reply-To: <515233@nixpkgs.nixlore.dev>
References: <515233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515233/commits/5570bbad2f588c1bcaf8d23fa5c996d9526466a6
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsStatic produces static-pie (ET_DYN) executables, so the PIE check
is no longer expected to fail.
---
 pkgs/test/cc-wrapper/hardening.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/test/cc-wrapper/hardening.nix b/pkgs/test/cc-wrapper/hardening.nix
index fe00383b5af6..f38935067033 100644
--- a/pkgs/test/cc-wrapper/hardening.nix
+++ b/pkgs/test/cc-wrapper/hardening.nix
@@ -501,11 +501,9 @@ nameDrvAfterAttrName (
       )
     );
 
-    pieAlwaysEnabled = brokenIf stdenv.hostPlatform.isStatic (
-      checkTestBin (f2exampleWithStdEnv stdenv { }) {
-        ignorePie = false;
-      }
-    );
+    pieAlwaysEnabled = checkTestBin (f2exampleWithStdEnv stdenv { }) {
+      ignorePie = false;
+    };
 
     relROExplicitEnabled =
       checkTestBin
