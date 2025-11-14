From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victoriatraces: 0.2.0 -> 0.5.0, add myself as maintainer
Date: Fri, 14 Nov 2025 17:08:50 +0000
Message-ID: <461640.patch.1699b73734dc@nixpkgs.nixlore.dev>
In-Reply-To: <461640@nixpkgs.nixlore.dev>
References: <461640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461640/commits/1699b73734dc04b81e880d8997bb06f2e6eca812
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLogs:
* https://github.com/VictoriaMetrics/VictoriaTraces/releases/tag/v0.3.0
* https://github.com/VictoriaMetrics/VictoriaTraces/releases/tag/v0.4.0
* https://github.com/VictoriaMetrics/VictoriaTraces/releases/tag/v0.4.1
* https://github.com/VictoriaMetrics/VictoriaTraces/releases/tag/v0.5.0
---
 pkgs/by-name/vi/victoriatraces/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/vi/victoriatraces/package.nix b/pkgs/by-name/vi/victoriatraces/package.nix
index 6c18d0ca0035..91f273e34550 100644
--- a/pkgs/by-name/vi/victoriatraces/package.nix
+++ b/pkgs/by-name/vi/victoriatraces/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "VictoriaTraces";
-  version = "0.2.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "VictoriaMetrics";
     repo = "VictoriaTraces";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b4/ix191xtW2HpczfRbez2gibgGx7jBRm0hvuP/rTpA=";
+    hash = "sha256-jmcwn2/UB87wOBCHvquHIgc+a/sCXnxC63nddlZuSL0=";
   };
 
   vendorHash = null;
@@ -31,12 +31,6 @@ buildGoModule (finalAttrs: {
     ++ lib.optionals withVtStorage [ "app/vtstorage" ]
     ++ lib.optionals withVtGen [ "app/vtgen" ];
 
-  postPatch = ''
-    # Allow older go versions
-    substituteInPlace go.mod \
-      --replace-fail "go 1.24.6" "go ${finalAttrs.passthru.go.version}"
-  '';
-
   ldflags = [
     "-s"
     "-w"
@@ -56,7 +50,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://docs.victoriametrics.com/victoriatraces/";
     description = "Fast open-source observability solution for distributed traces";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ cmacrae ];
+    maintainers = with lib.maintainers; [
+      cmacrae
+      ma27
+    ];
     changelog = "https://github.com/VictoriaMetrics/VictoriaTraces/releases/tag/${finalAttrs.src.tag}";
     mainProgram = "victoria-traces";
   };
