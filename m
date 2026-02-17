From: "dtvillafana" <82293276+dtvillafana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fix: PR recommendations
Date: Tue, 17 Feb 2026 17:13:12 +0000
Message-ID: <491443.patch.9deeedb5c750@nixpkgs.nixlore.dev>
In-Reply-To: <491443@nixpkgs.nixlore.dev>
References: <491443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491443/commits/9deeedb5c75076e20d76a6f331466a6916eaf0b7
X-GitHub-Login: dtvillafana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ansible-language-server/default.nix       | 25 +++++++------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/tools/language-servers/ansible-language-server/default.nix b/pkgs/development/tools/language-servers/ansible-language-server/default.nix
index ece88fb4838b..ba885c80c58a 100644
--- a/pkgs/development/tools/language-servers/ansible-language-server/default.nix
+++ b/pkgs/development/tools/language-servers/ansible-language-server/default.nix
@@ -8,35 +8,28 @@
   python3,
   writableTmpDirAsHomeHook,
 }:
-
-let
-  yarn-berry = yarn-berry_4;
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ansible-language-server";
   version = "26.1.3";
 
   src = fetchFromGitHub {
     owner = "ansible";
     repo = "vscode-ansible";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-DsEW3xP8Fa9nwPuyEFVqG6rvAZgr4TDB6jhyixdvqt8=";
   };
 
   missingHashes = ./missing-hashes.json;
 
-  offlineCache = yarn-berry.fetchYarnBerryDeps {
-    inherit src missingHashes;
+  offlineCache = yarn-berry_4.fetchYarnBerryDeps {
+    inherit (finalAttrs) src missingHashes;
     hash = "sha256-GScYVFdG8MMtPjtXfz7e6Y+A1tFMF9T8suvU+/BhsHY=";
   };
-in
-stdenv.mkDerivation {
-  pname = "ansible-language-server";
-  inherit version src;
-
-  inherit offlineCache missingHashes;
 
   nativeBuildInputs = [
     nodejs
-    yarn-berry
-    yarn-berry.yarnBerryConfigHook
+    yarn-berry_4
+    yarn-berry_4.yarnBerryConfigHook
     makeWrapper
     writableTmpDirAsHomeHook
   ];
@@ -72,7 +65,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    changelog = "https://github.com/ansible/vscode-ansible/releases/tag/v${version}";
+    changelog = "https://github.com/ansible/vscode-ansible/releases/tag/v${finalAttrs.version}";
     description = "Ansible Language Server";
     mainProgram = "ansible-language-server";
     homepage = "https://github.com/ansible/vscode-ansible";
@@ -82,4 +75,4 @@ stdenv.mkDerivation {
       robsliwi
     ];
   };
-}
+})
