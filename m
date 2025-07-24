From: "Hugo Renard" <hugo.renard@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] listmonk: fix inject version in the correct variable
Date: Thu, 24 Jul 2025 14:17:13 +0000
Message-ID: <428070.patch.e04743decc66@nixpkgs.nixlore.dev>
In-Reply-To: <428070@nixpkgs.nixlore.dev>
References: <428070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428070/commits/e04743decc66a4c1b7c2dde739a6388254563e82
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/listmonk/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/listmonk/package.nix b/pkgs/by-name/li/listmonk/package.nix
index f36ff82c309b..81d528b4df4d 100644
--- a/pkgs/by-name/li/listmonk/package.nix
+++ b/pkgs/by-name/li/listmonk/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   callPackage,
@@ -27,7 +28,8 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${finalAttrs.version}"
+    "-X main.versionString=${finalAttrs.version}"
+    "-X \"main.buildString=v${finalAttrs.version} (${stdenv.hostPlatform.system})\""
   ];
 
   postInstall = ''
