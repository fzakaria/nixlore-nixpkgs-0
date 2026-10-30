From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-interactive-rebase-tool: use system libgit2
Date: Fri, 30 Oct 2026 00:30:44 +0000
Message-ID: <580746.patch.7605a0e70721@nixpkgs.nixlore.dev>
In-Reply-To: <580746@nixpkgs.nixlore.dev>
References: <580746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580746/commits/7605a0e70721a1f365132928d9fcbf1122015a29
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gi/git-interactive-rebase-tool/package.nix  | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-interactive-rebase-tool/package.nix b/pkgs/by-name/gi/git-interactive-rebase-tool/package.nix
index d4cac8660998..ec31a27318fb 100644
--- a/pkgs/by-name/gi/git-interactive-rebase-tool/package.nix
+++ b/pkgs/by-name/gi/git-interactive-rebase-tool/package.nix
@@ -2,6 +2,9 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  fetchpatch,
+  pkg-config,
+  libgit2,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -15,7 +18,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-NlnESZua4OP7rhMoER/VgBST9THqISQ0LCG1ZakNTqs=";
   };
 
-  cargoHash = "sha256-WTg1o2iF5/UOVIqKFqGbC28B4HrKJWM0+XCHgaA1lc4=";
+  cargoPatches = [
+    (fetchpatch {
+      name = "update_git2_to_0.20.0.patch";
+      url = "https://github.com/MitMaro/git-interactive-rebase-tool/commit/4f04527a23aca92675423aefe093247d87f05298.patch";
+      hash = "sha256-XvX07x9p0gcs6FYChDpYDsp58LkrjTtw3M3Oyp7YetY=";
+    })
+  ];
+
+  cargoHash = "sha256-D4X6INF7sPzfpmBTO84pnfqNlCot+JwZCtKJ64oPyHQ=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libgit2 ];
 
   # Compilation during tests fails if this env var is not set.
   preCheck = "export GIRT_BUILD_GIT_HASH=${finalAttrs.version}";
