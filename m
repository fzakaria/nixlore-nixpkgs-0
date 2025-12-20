From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] code: add update script
Date: Sat, 20 Dec 2025 02:59:05 +0000
Message-ID: <472594.patch.686d1ce84109@nixpkgs.nixlore.dev>
In-Reply-To: <472594@nixpkgs.nixlore.dev>
References: <472594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472594/commits/686d1ce841098dba7b03a74a4951703b94460468
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d654f1d3936097f0892adfa87e538ff86f1e7860)
---
 pkgs/by-name/co/code/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/code/package.nix b/pkgs/by-name/co/code/package.nix
index 73bf12a7910c..c2d20a228c76 100644
--- a/pkgs/by-name/co/code/package.nix
+++ b/pkgs/by-name/co/code/package.nix
@@ -1,6 +1,7 @@
 {
   fetchFromGitHub,
   lib,
+  nix-update-script,
   openssl,
   pkg-config,
   rustPlatform,
@@ -52,6 +53,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Fast, effective, mind-blowing, coding CLI";
     homepage = "https://github.com/just-every/code";
