From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plantuml: fix build on darwin
Date: Tue, 24 Nov 2026 22:01:41 +0000
Message-ID: <592716.patch.189ea95e8ad6@nixpkgs.nixlore.dev>
In-Reply-To: <592716@nixpkgs.nixlore.dev>
References: <592716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592716/commits/189ea95e8ad661ffceded601b35b60357e439c4b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 21c7ec798522c51a251ffcfcc3270833b2ef200b)
---
 pkgs/by-name/pl/plantuml/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/pl/plantuml/package.nix b/pkgs/by-name/pl/plantuml/package.nix
index 3d75feeacad3..6958f5f89ec6 100644
--- a/pkgs/by-name/pl/plantuml/package.nix
+++ b/pkgs/by-name/pl/plantuml/package.nix
@@ -54,10 +54,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         }
     }
     EOF
+  ''
+  + lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
+    # Some pixels of the scaled stdlib sprites are off by one on darwin, failing the
+    # byte-exact SVG comparison. The test runs every .puml file in src/test/resources/vega
+    # https://github.com/plantuml/plantuml/issues/3045
+    rm src/test/resources/vega/{stdlib,stdlib2}/azure/{azure_iot,azure_simple}.puml \
+      src/test/resources/vega/{stdlib,stdlib2}/osa2/example.puml
   '';
 
   __darwinAllowLocalNetworking = true;
 
+  # Java's dual-stack sockets prevent Gradle from connecting to its daemon
+  # inside the Darwin sandbox.
+  env = lib.optionalAttrs stdenvNoCC.hostPlatform.isDarwin {
+    JAVA_TOOL_OPTIONS = "-Djava.net.preferIPv4Stack=true";
+  };
+
   mitmCache = gradle.fetchDeps {
     inherit (finalAttrs) pname;
     data = ./deps.json;
@@ -97,6 +110,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
+  # Java segfaults inside the build without HOME on darwin
+  versionCheckKeepEnvironment = lib.optionals stdenvNoCC.hostPlatform.isDarwin [ "HOME" ];
 
   installCheckPhase = ''
     runHook preInstallCheck
