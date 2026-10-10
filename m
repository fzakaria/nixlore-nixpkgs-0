From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinact: use installAgentSkills hook
Date: Sat, 10 Oct 2026 09:01:42 +0000
Message-ID: <572427.patch.54d8c0b239bc@nixpkgs.nixlore.dev>
In-Reply-To: <572427@nixpkgs.nixlore.dev>
References: <572427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572427/commits/54d8c0b239bcebac4e3b97537f1c37a4eac1165b
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream provides agent skills in version v5.0.0:
https://github.com/suzuki-shunsuke/pinact/commit/a4f45e095b184794ac1f82b6b07cc35b0b8cfe7b
---
 pkgs/by-name/pi/pinact/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
index b8c8013a1dc1..89d6d3527e0d 100644
--- a/pkgs/by-name/pi/pinact/package.nix
+++ b/pkgs/by-name/pi/pinact/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   buildGo127Module,
   installShellFiles,
+  installAgentSkills,
   versionCheckHook,
   nix-update-script,
 }:
@@ -32,6 +33,7 @@ buildGo127Module (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
+    installAgentSkills
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
