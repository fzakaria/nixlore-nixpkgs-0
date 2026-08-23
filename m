From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] asnmap: add nix-update-script
Date: Sun, 23 Aug 2026 12:09:52 +0000
Message-ID: <555724.patch.96bc1a0d0356@nixpkgs.nixlore.dev>
In-Reply-To: <555724@nixpkgs.nixlore.dev>
References: <555724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555724/commits/96bc1a0d035606a832e0f6b44ca2fd26028a6d6c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asnmap/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/as/asnmap/package.nix b/pkgs/by-name/as/asnmap/package.nix
index 20e26582cc7a..732dfe37c051 100644
--- a/pkgs/by-name/as/asnmap/package.nix
+++ b/pkgs/by-name/as/asnmap/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
@@ -35,6 +36,8 @@ buildGoModule (finalAttrs: {
 
   versionCheckKeepEnvironment = [ "HOME" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tool to gather network ranges using ASN information";
     homepage = "https://github.com/projectdiscovery/asnmap";
