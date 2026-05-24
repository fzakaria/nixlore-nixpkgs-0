From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/85] openclaw: patch for skills in store
Date: Sun, 24 May 2026 16:40:54 +0000
Message-ID: <523674.patch.4bafbf7d4516@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/4bafbf7d4516eed7e9e82fbc6b33ec5722701fff
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openclaw/package.nix          |  4 +++
 .../by-name/op/openclaw/skills-in-store.patch | 28 +++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/op/openclaw/skills-in-store.patch

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index 6f99a452cf40..7c174c584141 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -109,6 +109,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru.updateScript = ./update.sh;
 
+  patches = [
+    ./skills-in-store.patch
+  ];
+
   meta = {
     description = "Self-hosted, open-source AI assistant/agent";
     longDescription = ''
diff --git a/pkgs/by-name/op/openclaw/skills-in-store.patch b/pkgs/by-name/op/openclaw/skills-in-store.patch
new file mode 100644
index 000000000000..ebdcaae6d762
--- /dev/null
+++ b/pkgs/by-name/op/openclaw/skills-in-store.patch
@@ -0,0 +1,28 @@
+From 0e130762f790845aff0bcbadaf826b25cb5566ab Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
+Date: Tue, 7 Apr 2026 21:39:18 +0200
+Subject: [PATCH] Skills: allow /nix/store paths in containment check
+
+---
+ src/agents/skills/workspace.ts | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/src/agents/skills/workspace.ts b/src/agents/skills/workspace.ts
+index 2b51a6d80b..bdb8228458 100644
+--- a/src/agents/skills/workspace.ts
++++ b/src/agents/skills/workspace.ts
+@@ -167,6 +167,11 @@ function resolveContainedSkillPath(params: {
+   if (isPathInside(params.rootRealPath, candidateRealPath)) {
+     return candidateRealPath;
+   }
++  // Allow Nix store paths: skills installed via Nix resolve outside their
++  // configured root through /nix/store symlinks, which is expected.
++  if (candidateRealPath.startsWith("/nix/store/")) {
++    return candidateRealPath;
++  }
+   warnEscapedSkillPath({
+     source: params.source,
+     rootDir: params.rootDir,
+-- 
+2.53.0
+
