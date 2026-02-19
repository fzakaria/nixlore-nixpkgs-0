From: "techknowlogick" <git@tklk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tea: 0.11.1 -> 0.12.0
Date: Thu, 19 Feb 2026 22:04:25 +0000
Message-ID: <492266.patch.daf841152873@nixpkgs.nixlore.dev>
In-Reply-To: <492266@nixpkgs.nixlore.dev>
References: <492266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492266/commits/daf841152873a2a5ef7c21ee46066ba897074068
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tea/package.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/tea/package.nix b/pkgs/by-name/te/tea/package.nix
index dc76c05afd7c..f77e8190609a 100644
--- a/pkgs/by-name/te/tea/package.nix
+++ b/pkgs/by-name/te/tea/package.nix
@@ -4,28 +4,40 @@
   fetchFromGitea,
   installShellFiles,
   stdenv,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "tea";
-  version = "0.11.1";
+  version = "0.12.0";
 
   src = fetchFromGitea {
     domain = "gitea.com";
     owner = "gitea";
     repo = "tea";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-bphXaE5qPNzqn+PlzESZadpwbS6KryJEnL7hH/CBoTI=";
+    sha256 = "sha256-yaktVULY9eGRyWVqbwjZSo5d9DhHJMycfdEwZgxaLnw=";
   };
 
-  vendorHash = "sha256-Y9YDwfubT+RR1v6BTFD+A8GP2ArQaIIoMJmak+Vcx88=";
+  vendorHash = "sha256-u4GTrdxmsfxC8s0LwQbsbky/zk1pW5VNSp4+7ZCIxzY=";
 
   ldflags = [
-    "-X code.gitea.io/tea/cmd.Version=${finalAttrs.version}"
+    "-s"
+    "-w"
+    "-X code.gitea.io/tea/modules/version.Version=${finalAttrs.version}"
+    "-X code.gitea.io/tea/modules/version.Tags=nixpkgs"
+    "-X code.gitea.io/tea/modules/version.SDK=0.23.2"
+  ];
+
+  checkFlags = [
+    # requires a git repository
+    "-skip=TestRepoFromPath_Worktree"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd tea \
       --bash <($out/bin/tea completion bash) \
