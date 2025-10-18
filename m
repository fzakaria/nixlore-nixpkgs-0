From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nqp: use versionCheckHook
Date: Sat, 18 Oct 2025 20:05:59 +0000
Message-ID: <453309.patch.6b942540b39c@nixpkgs.nixlore.dev>
In-Reply-To: <453309@nixpkgs.nixlore.dev>
References: <453309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453309/commits/6b942540b39c876506416795d0f173b64c358406
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/nqp.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/rakudo/nqp.nix b/pkgs/development/interpreters/rakudo/nqp.nix
index c4ce2cc1affe..d688bb5f93c9 100644
--- a/pkgs/development/interpreters/rakudo/nqp.nix
+++ b/pkgs/development/interpreters/rakudo/nqp.nix
@@ -4,6 +4,7 @@
   moarvm,
   perl,
   stdenv,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     ln -fs ${moarvm}/$share_dir/{Nodes,Ops}.nqp $out/$share_dir
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "Lightweight Raku-like environment for virtual machines";
     homepage = "https://github.com/Raku/nqp";
