From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prek: use system aws-lc
Date: Fri, 30 Oct 2026 00:07:13 +0000
Message-ID: <580738.patch.6df425615992@nixpkgs.nixlore.dev>
In-Reply-To: <580738@nixpkgs.nixlore.dev>
References: <580738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580738/commits/6df42561599294878d552be3858c649ade5683c5
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/j178/prek/blob/v0.5.7/Cargo.lock#L256
---
 pkgs/by-name/pr/prek/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index d1d4d473a00f..5294bf19762b 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   rustPlatform,
   installShellFiles,
+  pkg-config,
+  aws-lc,
   versionCheckHook,
   nix-update-script,
 }:
@@ -24,6 +26,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
   ];
 
   # many tests just do not work, as they require network access
