From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/93] aeron: remove superflous usage of pname
Date: Tue, 05 May 2026 18:03:47 +0000
Message-ID: <516961.patch.ba014dfd7029@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/ba014dfd7029cd83b58c2bf2444dc3c9272103f0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aeron/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ae/aeron/package.nix b/pkgs/by-name/ae/aeron/package.nix
index 43d8756ad455..676775c0f6ba 100644
--- a/pkgs/by-name/ae/aeron/package.nix
+++ b/pkgs/by-name/ae/aeron/package.nix
@@ -694,8 +694,8 @@ stdenv.mkDerivation {
     runHook preInstall
 
     mkdir --parents "$out/share/java"
-    ln --symbolic "${aeronAll.jar}" "$out/share/java/${pname}-all.jar"
-    ln --symbolic "${aeronSamples.jar}" "$out/share/java/${pname}-samples.jar"
+    ln --symbolic "${aeronAll.jar}" "$out/share/java/aeron-all.jar"
+    ln --symbolic "${aeronSamples.jar}" "$out/share/java/aeron-samples.jar"
 
     runHook postInstall
   '';
@@ -708,13 +708,13 @@ stdenv.mkDerivation {
         --add-flags "$2"
     }
 
-    wrap "${pname}-media-driver" io.aeron.driver.MediaDriver
-    wrap "${pname}-stat" io.aeron.samples.AeronStat
-    wrap "${pname}-archiving-media-driver" io.aeron.archive.ArchivingMediaDriver
-    wrap "${pname}-archive-tool" io.aeron.archive.ArchiveTool
-    wrap "${pname}-logging-agent" io.aeron.agent.DynamicLoggingAgent
-    wrap "${pname}-clustered-media-driver" io.aeron.cluster.ClusteredMediaDriver
-    wrap "${pname}-cluster-tool" io.aeron.cluster.ClusterTool
+    wrap "aeron-media-driver" io.aeron.driver.MediaDriver
+    wrap "aeron-stat" io.aeron.samples.AeronStat
+    wrap "aeron-archiving-media-driver" io.aeron.archive.ArchivingMediaDriver
+    wrap "aeron-archive-tool" io.aeron.archive.ArchiveTool
+    wrap "aeron-logging-agent" io.aeron.agent.DynamicLoggingAgent
+    wrap "aeron-clustered-media-driver" io.aeron.cluster.ClusteredMediaDriver
+    wrap "aeron-cluster-tool" io.aeron.cluster.ClusterTool
   '';
 
   passthru = {
@@ -725,7 +725,7 @@ stdenv.mkDerivation {
     description = "Low-latency messaging library";
     homepage = "https://aeron.io/";
     license = lib.licenses.asl20;
-    mainProgram = "${pname}-media-driver";
+    mainProgram = "aeron-media-driver";
     maintainers = [ lib.maintainers.vaci ];
     sourceProvenance = [
       lib.sourceTypes.binaryBytecode
