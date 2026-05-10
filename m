From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ssh-tpm-agent: install man pages
Date: Sun, 10 May 2026 19:02:31 +0000
Message-ID: <518803.patch.62d38ee3ac36@nixpkgs.nixlore.dev>
In-Reply-To: <518803@nixpkgs.nixlore.dev>
References: <518803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518803/commits/62d38ee3ac36ec99660562a5ad76d219e1253ec5
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssh-tpm-agent/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ss/ssh-tpm-agent/package.nix b/pkgs/by-name/ss/ssh-tpm-agent/package.nix
index a7fe43b561b4..b6892641a216 100644
--- a/pkgs/by-name/ss/ssh-tpm-agent/package.nix
+++ b/pkgs/by-name/ss/ssh-tpm-agent/package.nix
@@ -3,6 +3,8 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
+  installShellFiles,
+  asciidoctor,
   openssh,
   openssl,
 }:
@@ -22,13 +24,14 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-N7JuMUy5Z+HVhxsqESlBkHcHVipRYM8ncx/wR77k1fw=";
 
-  buildInputs = [
-    openssl
+  nativeBuildInputs = [
+    installShellFiles
+    asciidoctor
   ];
 
-  nativeCheckInputs = [
-    openssh
-  ];
+  buildInputs = [ openssl ];
+
+  nativeCheckInputs = [ openssh ];
 
   # disable broken tests, see https://github.com/NixOS/nixpkgs/pull/394097
   preCheck = ''
@@ -37,6 +40,11 @@ buildGoModule (finalAttrs: {
     substituteInPlace internal/keyring/threadkeyring_test.go --replace-fail ENOKEY ENOENT
   '';
 
+  postInstall = ''
+    make man
+    installManPage man/*.1
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
