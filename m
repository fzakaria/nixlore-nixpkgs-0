From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bead-add: use installBin
Date: Wed, 15 Jul 2026 23:38:00 +0000
Message-ID: <542405.patch.e8852a21809f@nixpkgs.nixlore.dev>
In-Reply-To: <542405@nixpkgs.nixlore.dev>
References: <542405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542405/commits/e8852a21809fa17e467a70cbde013650848f8b6e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/beancount/bean-add.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/beancount/bean-add.nix b/pkgs/applications/office/beancount/bean-add.nix
index ca6203a771fd..91ed7e4894ef 100644
--- a/pkgs/applications/office/beancount/bean-add.nix
+++ b/pkgs/applications/office/beancount/bean-add.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   python3Packages,
+  installShellFiles,
 }:
 
 stdenv.mkDerivation {
@@ -18,10 +19,10 @@ stdenv.mkDerivation {
 
   propagatedBuildInputs = with python3Packages; [ python ];
 
-  installPhase = ''
-    mkdir -p $out/bin/
-    cp bean-add $out/bin/bean-add
-    chmod +x $out/bin/bean-add
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installBin bean-add
   '';
 
   meta = {
