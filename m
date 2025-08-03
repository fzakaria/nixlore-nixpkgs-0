From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mubeng: add versionCheckHook
Date: Sun, 03 Aug 2025 17:44:54 +0000
Message-ID: <430703.patch.5f6508e8e2b2@nixpkgs.nixlore.dev>
In-Reply-To: <430703@nixpkgs.nixlore.dev>
References: <430703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430703/commits/5f6508e8e2b2419f545770828438208d356ddd5a
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mubeng/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mu/mubeng/package.nix b/pkgs/by-name/mu/mubeng/package.nix
index 8b917aca96b9..c0f0d801d1be 100644
--- a/pkgs/by-name/mu/mubeng/package.nix
+++ b/pkgs/by-name/mu/mubeng/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -23,6 +24,12 @@ buildGoModule rec {
     "-X=github.com/mubeng/mubeng/common.Version=${version}"
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
   meta = {
     description = "Proxy checker and IP rotator";
     homepage = "https://github.com/mubeng/mubeng";
