From: "techknowlogick" <git@tklk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tea: 0.10.1 -> 0.11.0
Date: Mon, 15 Sep 2025 05:20:52 +0000
Message-ID: <443069.patch.caf5ced5ec34@nixpkgs.nixlore.dev>
In-Reply-To: <443069@nixpkgs.nixlore.dev>
References: <443069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443069/commits/caf5ced5ec3444f5aad7609184bbce19b49b2303
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitea.com/gitea/tea/compare/v0.10.1...v0.11.0
---
 pkgs/by-name/te/tea/package.nix | 33 ++++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/te/tea/package.nix b/pkgs/by-name/te/tea/package.nix
index 00faa35624e8..8b804c770f6f 100644
--- a/pkgs/by-name/te/tea/package.nix
+++ b/pkgs/by-name/te/tea/package.nix
@@ -3,32 +3,22 @@
   buildGoModule,
   fetchFromGitea,
   installShellFiles,
+  stdenv,
 }:
 
 buildGoModule rec {
   pname = "tea";
-  version = "0.10.1";
+  version = "0.11.0";
 
   src = fetchFromGitea {
     domain = "gitea.com";
     owner = "gitea";
     repo = "tea";
     rev = "v${version}";
-    sha256 = "sha256-Dhb3y13sxkyE+2BjNj7YcsjiIPgznIVyuzWs0F8LNfU=";
+    sha256 = "sha256-jM/TR3bApWv0ci98Vb/0YPjlmLuO91WPY9eMHBInIQI=";
   };
 
-  vendorHash = "sha256-mKCsBPBWs3+61em53cEB0shTLXgUg4TivJRogy1tYXw=";
-
-  meta = with lib; {
-    description = "Gitea official CLI client";
-    homepage = "https://gitea.com/gitea/tea";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      j4m3s
-      techknowlogick
-    ];
-    mainProgram = "tea";
-  };
+  vendorHash = "sha256-Y9YDwfubT+RR1v6BTFD+A8GP2ArQaIIoMJmak+Vcx88=";
 
   ldflags = [
     "-X code.gitea.io/tea/cmd.Version=${version}"
@@ -36,7 +26,7 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  postInstall = ''
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd tea \
       --bash <($out/bin/tea completion bash) \
       --fish <($out/bin/tea completion fish) \
@@ -44,5 +34,18 @@ buildGoModule rec {
 
     mkdir $out/share/powershell/ -p
     $out/bin/tea completion pwsh > $out/share/powershell/tea.Completion.ps1
+
+    $out/bin/tea man --out $out/share/man/man1/tea.1
   '';
+
+  meta = with lib; {
+    description = "Gitea official CLI client";
+    homepage = "https://gitea.com/gitea/tea";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      j4m3s
+      techknowlogick
+    ];
+    mainProgram = "tea";
+  };
 }
