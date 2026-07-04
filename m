From: "zi3m5f" <113244000+zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sambaFull: fix samba-tool missing cryptography module
Date: Sat, 04 Jul 2026 19:07:40 +0000
Message-ID: <538462.patch.62f5d5222cd4@nixpkgs.nixlore.dev>
In-Reply-To: <538462@nixpkgs.nixlore.dev>
References: <538462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538462/commits/62f5d5222cd49babc8c90d6f3c1613abc4b0162e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

samba-tool depends on cryptography python module so add it to pythonPath
if enableDomainController and also check with versionSambaTool test.

(cherry picked from commit a59124a4b0d5c8a4eb07da90f10187768d0091f3)
---
 pkgs/servers/samba/4.x.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 22f9cbf3aba3..5ca73ec6c351 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -285,6 +285,9 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.dnspython
     python3Packages.markdown
     tdb
+  ]
+  ++ lib.optionals enableDomainController [
+    python3Packages.cryptography
   ];
 
   strictDeps = true;
@@ -348,6 +351,13 @@ stdenv.mkDerivation (finalAttrs: {
       command = "${finalAttrs.finalPackage}/bin/smbd -V";
       package = finalAttrs.finalPackage;
     };
+  }
+  // lib.optionalAttrs enableDomainController {
+    versionSambaTool = testers.testVersion {
+      command = "${lib.getExe' finalAttrs.finalPackage "samba-tool"} --version";
+      package = finalAttrs.finalPackage;
+      version = finalAttrs.version;
+    };
   };
 
   meta = {
