From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tests/cc-wrapper/hardening: add pieDisabledWithNoPie test
Date: Thu, 30 Apr 2026 23:24:32 +0000
Message-ID: <515233.patch.d95da5c15c1d@nixpkgs.nixlore.dev>
In-Reply-To: <515233@nixpkgs.nixlore.dev>
References: <515233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515233/commits/d95da5c15c1d8cbfe4d9d7203c35c2ae149cd475
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verifies that -no-pie binaries aren't PIE
---
 pkgs/test/cc-wrapper/hardening.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/test/cc-wrapper/hardening.nix b/pkgs/test/cc-wrapper/hardening.nix
index f38935067033..529f54c9986c 100644
--- a/pkgs/test/cc-wrapper/hardening.nix
+++ b/pkgs/test/cc-wrapper/hardening.nix
@@ -505,6 +505,18 @@ nameDrvAfterAttrName (
       ignorePie = false;
     };
 
+    pieDisabledWithNoPie =
+      checkTestBin
+        (f2exampleWithStdEnv stdenv {
+          env = {
+            TEST_EXTRA_FLAGS = "-no-pie";
+          };
+        })
+        {
+          ignorePie = false;
+          expectFailure = true;
+        };
+
     relROExplicitEnabled =
       checkTestBin
         (f2exampleWithStdEnv stdenv {
