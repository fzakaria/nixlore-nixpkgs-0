From: "dtvillafana" <82293276+dtvillafana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix: use actual package version instead of repo version
Date: Tue, 17 Feb 2026 17:13:13 +0000
Message-ID: <491443.patch.42d38666ca8e@nixpkgs.nixlore.dev>
In-Reply-To: <491443@nixpkgs.nixlore.dev>
References: <491443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491443/commits/42d38666ca8e60e2e0d4d4fd1d6ab9f77d984e33
X-GitHub-Login: dtvillafana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../language-servers/ansible-language-server/default.nix   | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/language-servers/ansible-language-server/default.nix b/pkgs/development/tools/language-servers/ansible-language-server/default.nix
index ba885c80c58a..847cc0241253 100644
--- a/pkgs/development/tools/language-servers/ansible-language-server/default.nix
+++ b/pkgs/development/tools/language-servers/ansible-language-server/default.nix
@@ -10,12 +10,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ansible-language-server";
-  version = "26.1.3";
+  version = "1.2.4"; # Language server version from the repo at packages/ansible-language-server/package.json
+  vscodeAnsibleVersion = "26.1.3"; # vscode-ansible version
 
   src = fetchFromGitHub {
     owner = "ansible";
     repo = "vscode-ansible";
-    tag = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.vscodeAnsibleVersion}";
     hash = "sha256-DsEW3xP8Fa9nwPuyEFVqG6rvAZgr4TDB6jhyixdvqt8=";
   };
 
@@ -65,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    changelog = "https://github.com/ansible/vscode-ansible/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/ansible/vscode-ansible/releases/tag/v${finalAttrs.vscodeAnsibleVersion}";
     description = "Ansible Language Server";
     mainProgram = "ansible-language-server";
     homepage = "https://github.com/ansible/vscode-ansible";
