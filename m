From: "Marin" <git@mar.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] age-plugin-tpm: add versionCheckHook
Date: Mon, 26 Jan 2026 17:11:14 +0000
Message-ID: <484081.patch.3cecf58e1938@nixpkgs.nixlore.dev>
In-Reply-To: <484081@nixpkgs.nixlore.dev>
References: <484081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484081/commits/3cecf58e1938046a95adffdc8eb7444776e384e0
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/age-plugin-tpm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ag/age-plugin-tpm/package.nix b/pkgs/by-name/ag/age-plugin-tpm/package.nix
index 54a2a8ad6cc8..38af494ca43e 100644
--- a/pkgs/by-name/ag/age-plugin-tpm/package.nix
+++ b/pkgs/by-name/ag/age-plugin-tpm/package.nix
@@ -7,6 +7,7 @@
   swtpm,
   openssl,
   age,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -28,6 +29,7 @@ buildGoModule rec {
     age
     swtpm
   ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   buildInputs = [
     openssl
