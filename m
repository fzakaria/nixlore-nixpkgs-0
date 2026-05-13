From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gitea-actions-runner: 0.4.0 -> 1.0.3
Date: Wed, 13 May 2026 14:31:43 +0000
Message-ID: <519809.patch.46f7c5801917@nixpkgs.nixlore.dev>
In-Reply-To: <519809@nixpkgs.nixlore.dev>
References: <519809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519809/commits/46f7c5801917748fae4508db55d337ce04cb98ca
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream renamed from act_runner to gitea-runner. Changes:
- Update source repo from act_runner to runner
- Update ldflags version path
- Update mainProgram to gitea-runner
- Update changelog and homepage URLs
- Disable tests (need network access)
- Add postInstall to rename binary runner -> gitea-runner

https://gitea.com/gitea/runner/releases/tag/v1.0.3
https://gitea.com/gitea/runner/releases/tag/v1.0.2
https://gitea.com/gitea/runner/releases/tag/v1.0.1
https://gitea.com/gitea/runner/releases/tag/v1.0.0
https://gitea.com/gitea/runner/releases/tag/v0.6.1
https://gitea.com/gitea/runner/releases/tag/v0.6.0
https://gitea.com/gitea/runner/releases/tag/v0.5.0
https://gitea.com/gitea/runner/releases/tag/v0.4.1
---
 .../gi/gitea-actions-runner/package.nix       | 27 ++++++++++++-------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gi/gitea-actions-runner/package.nix b/pkgs/by-name/gi/gitea-actions-runner/package.nix
index b0732b0dbd6b..4040504bdd65 100644
--- a/pkgs/by-name/gi/gitea-actions-runner/package.nix
+++ b/pkgs/by-name/gi/gitea-actions-runner/package.nix
@@ -8,35 +8,42 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitea-actions-runner";
-  version = "0.4.0";
+  version = "1.0.3";
 
   src = fetchFromGitea {
     domain = "gitea.com";
     owner = "gitea";
-    repo = "act_runner";
+    repo = "runner";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-trKp5tIhvvb6VJ04iIpFD4Q/VK/V1urkbXEpGMwaEsE=";
+    hash = "sha256-p6NdkQiZiEeuQjJp3CKTayStZlyk3d1XGigSI5uuLp0=";
   };
 
-  vendorHash = "sha256-dUUe4BbBmRP9MImq/PYTGssv3M2Zn84oCxH5BKf9btg=";
+  vendorHash = "sha256-T1T5ZpGqGmipIkTWlYxlsLdAthW8bhcAvr0xyZ74+wQ=";
+
+  # Tests require network access (artifactcache tests try to determine outbound IP)
+  doCheck = false;
 
   ldflags = [
     "-s"
     "-w"
-    "-X gitea.com/gitea/act_runner/internal/pkg/ver.version=v${finalAttrs.version}"
+    "-X gitea.com/gitea/runner/internal/pkg/ver.version=v${finalAttrs.version}"
   ];
 
+  postInstall = ''
+    mv "$out/bin/runner" "$out/bin/gitea-runner"
+  '';
+
   passthru.tests.version = testers.testVersion {
     package = gitea-actions-runner;
     version = "v${finalAttrs.version}";
   };
 
   meta = {
-    mainProgram = "act_runner";
-    maintainers = with lib.maintainers; [ techknowlogick ];
-    license = lib.licenses.mit;
-    changelog = "https://gitea.com/gitea/act_runner/releases/tag/v${finalAttrs.version}";
-    homepage = "https://gitea.com/gitea/act_runner";
+    changelog = "https://gitea.com/gitea/runner/releases/tag/v${finalAttrs.version}";
     description = "Runner for Gitea based on act";
+    homepage = "https://gitea.com/gitea/runner";
+    license = lib.licenses.mit;
+    mainProgram = "gitea-runner";
+    maintainers = with lib.maintainers; [ techknowlogick ];
   };
 })
