From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] urlfinder: add nix-update-script
Date: Sun, 23 Aug 2026 12:24:36 +0000
Message-ID: <555727.patch.022ee2ed20b8@nixpkgs.nixlore.dev>
In-Reply-To: <555727@nixpkgs.nixlore.dev>
References: <555727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555727/commits/022ee2ed20b8682e8d187d27a5d7c3846718b122
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urlfinder/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ur/urlfinder/package.nix b/pkgs/by-name/ur/urlfinder/package.nix
index 6ccf7d2865d3..e0f3a4e2dac7 100644
--- a/pkgs/by-name/ur/urlfinder/package.nix
+++ b/pkgs/by-name/ur/urlfinder/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
@@ -32,6 +33,8 @@ buildGoModule (finalAttrs: {
 
   versionCheckKeepEnvironment = [ "HOME" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tool for passively gathering URLs without active scanning";
     homepage = "https://github.com/projectdiscovery/urlfinder";
