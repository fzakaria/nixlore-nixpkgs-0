From: "Thibaut Smith" <thibaut.smith@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cortex-tools: 0.11.3 -> 0.21.1, update source
Date: Tue, 15 Sep 2026 22:08:01 +0000
Message-ID: <563727.patch.4ba13c852571@nixpkgs.nixlore.dev>
In-Reply-To: <563727@nixpkgs.nixlore.dev>
References: <563727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563727/commits/4ba13c852571afb80074f56be28016380c1fe71d
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cortex-tools/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/cortex-tools/package.nix b/pkgs/by-name/co/cortex-tools/package.nix
index 84ae824e5c51..b70a6e9ea5d1 100644
--- a/pkgs/by-name/co/cortex-tools/package.nix
+++ b/pkgs/by-name/co/cortex-tools/package.nix
@@ -10,13 +10,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "cortex-tools";
-  version = "0.11.3";
+  version = "0.21.1";
 
   src = fetchFromGitHub {
-    owner = "grafana-cold-storage";
+    owner = "cortexproject";
     repo = "cortex-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+GWUC+lnCn5Nw2WytSvW/UsIMmMelCCsnKdBCHuue24=";
+    hash = "sha256-TOD5QkZCkgyM2WAwx2BPFqFEfLJO5u867bPW3Y3CTnc=";
   };
 
   vendorHash = null;
@@ -31,7 +31,7 @@ buildGoModule (finalAttrs: {
   env.CGO_ENABLED = 0;
 
   ldflags = [
-    "-X github.com/grafana-cold-storage/cortex-tools/pkg/version.Version=${finalAttrs.src.tag}"
+    "-X github.com/cortexproject/cortex-tools/pkg/version.Version=${finalAttrs.src.tag}"
     "-s"
     "-w"
   ];
@@ -60,13 +60,14 @@ buildGoModule (finalAttrs: {
   versionCheckProgramArg = "version";
 
   meta = {
-    changelog = "https://github.com/grafana-cold-storage/cortex-tools/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/cortexproject/cortex-tools/releases/tag/${finalAttrs.src.tag}";
     description = "Tools used for interacting with Cortex, a Prometheus-compatible server";
     longDescription = ''
       Tools used for interacting with Cortex, a horizontally scalable, highly available, multi-tenant, long term Prometheus server:
 
       - benchtool: A powerful YAML driven tool for benchmarking Cortex write and query API.
       - cortextool: Interacts with user-facing Cortex APIs and backend storage components.
+      - chunktool: Interacts with chunks stored and indexed in Cortex storage backends.
       - logtool: Tool which parses Cortex query-frontend logs and formats them for easy analysis.
       - e2ealerting: Tool that helps measure how long an alert takes from scrape of sample to Alertmanager notification delivery.
     '';
