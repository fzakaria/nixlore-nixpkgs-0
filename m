From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "semgrep: fix build by pinning mcp to v1"
Date: Sat, 14 Nov 2026 20:21:29 +0000
Message-ID: <588331.patch.55916c162fd3@nixpkgs.nixlore.dev>
In-Reply-To: <588331@nixpkgs.nixlore.dev>
References: <588331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588331/commits/55916c162fd31eeb6da01ff2bd07868a3b3be4aa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 91c7535628c543445974573b6a394f7b65263788 because
versioned attributes are not allowed in Python package `dependencies`.
---
 pkgs/development/python-modules/semgrep/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/semgrep/default.nix b/pkgs/development/python-modules/semgrep/default.nix
index 14da55c38429..2425a3f22432 100644
--- a/pkgs/development/python-modules/semgrep/default.nix
+++ b/pkgs/development/python-modules/semgrep/default.nix
@@ -20,7 +20,7 @@
   exceptiongroup,
   glom,
   jsonschema,
-  mcp_1,
+  mcp,
   opentelemetry-api,
   opentelemetry-exporter-otlp-proto-http,
   opentelemetry-instrumentation-requests,
@@ -133,7 +133,7 @@ buildPythonPackage (finalAttrs: {
     exceptiongroup
     glom
     jsonschema
-    mcp_1
+    mcp
     opentelemetry-api
     opentelemetry-exporter-otlp-proto-http
     opentelemetry-instrumentation-requests
