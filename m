From: "Michael Vorburger" <mike@vorburger.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-tpm-agent: keyutils (fixes #505869)
Date: Thu, 02 Apr 2026 01:28:02 +0000
Message-ID: <505874.patch.45d3b4607618@nixpkgs.nixlore.dev>
In-Reply-To: <505874@nixpkgs.nixlore.dev>
References: <505874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505874/commits/45d3b4607618f3820cdb09319a3d20617dc11a5d
X-GitHub-Login: vorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssh-tpm-agent/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ss/ssh-tpm-agent/package.nix b/pkgs/by-name/ss/ssh-tpm-agent/package.nix
index 652a0e54b744..34add5998702 100644
--- a/pkgs/by-name/ss/ssh-tpm-agent/package.nix
+++ b/pkgs/by-name/ss/ssh-tpm-agent/package.nix
@@ -5,6 +5,7 @@
   nix-update-script,
   openssh,
   openssl,
+  keyutils,
 }:
 
 buildGoModule (finalAttrs: {
@@ -24,6 +25,7 @@ buildGoModule (finalAttrs: {
 
   buildInputs = [
     openssl
+    keyutils
   ];
 
   nativeCheckInputs = [
