From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: 2.15.0 -> 2.16.1
Date: Tue, 16 Jun 2026 10:03:51 +0000
Message-ID: <532272.patch.e5431964f5ae@nixpkgs.nixlore.dev>
In-Reply-To: <532272@nixpkgs.nixlore.dev>
References: <532272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532272/commits/e5431964f5ae70d4435ee441c626843acfb7dbf2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/mistral-vibe/compare/v2.15.0...v2.16.1

Changelog: https://github.com/mistralai/mistral-vibe/blob/v2.16.1/CHANGELOG.md
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 25e74941caae..369e67dcf710 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -22,13 +22,24 @@ let
           hash = "sha256-1KVy9s+zjlB4w7E45PMCWRxPus24bgBmmM3k2R9d+Jg=";
         };
       });
+      opentelemetry-exporter-otlp-proto-http =
+        prev.opentelemetry-exporter-otlp-proto-http.overridePythonAttrs
+          (old: {
+            disabledTests =
+              (old.disabledTests or [ ])
+              ++ lib.optionals stdenv.hostPlatform.isDarwin [
+                # AssertionError: False is not true
+                # self.assertTrue(0.75 < after - before < 1.25)
+                "test_retry_timeout"
+              ];
+          });
     };
   };
   python3Packages = python.pkgs;
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "2.15.0";
+  version = "2.16.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -36,7 +47,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UGi20sH/w5Yv6d89c8/1+ly3xssqnjhLug8Mvb62kK0=";
+    hash = "sha256-sv0gaEA7dvf4trxlsRQS9xA5Hiike5i/aLI3qYKP/lY=";
   };
 
   build-system = with python3Packages; [
