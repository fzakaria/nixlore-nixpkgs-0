From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victoriatraces: 0.5.0 -> 0.5.1
Date: Thu, 20 Nov 2025 22:19:42 +0000
Message-ID: <463573.patch.b242fd133a5d@nixpkgs.nixlore.dev>
In-Reply-To: <463573@nixpkgs.nixlore.dev>
References: <463573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463573/commits/b242fd133a5dbae45d466449fd6e72164ac80ae1
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/VictoriaMetrics/VictoriaTraces/releases/tag/v0.5.1
---
 pkgs/by-name/vi/victoriatraces/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/victoriatraces/package.nix b/pkgs/by-name/vi/victoriatraces/package.nix
index 91f273e34550..bfa7c48aba9c 100644
--- a/pkgs/by-name/vi/victoriatraces/package.nix
+++ b/pkgs/by-name/vi/victoriatraces/package.nix
@@ -13,15 +13,22 @@
 
 buildGoModule (finalAttrs: {
   pname = "VictoriaTraces";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "VictoriaMetrics";
     repo = "VictoriaTraces";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jmcwn2/UB87wOBCHvquHIgc+a/sCXnxC63nddlZuSL0=";
+    hash = "sha256-RvP3hLM8SoDN91PATTI5RTKwnJsomBtWIakRlBprEPA=";
   };
 
+  postPatch = ''
+    substituteInPlace go.mod \
+      --replace-fail "go 1.25.4" "go 1.25.3"
+    substituteInPlace vendor/modules.txt \
+      --replace-fail "go 1.25.4" "go 1.25.3"
+  '';
+
   vendorHash = null;
 
   subPackages =
