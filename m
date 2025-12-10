From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libbluray: enable all features by default
Date: Wed, 10 Dec 2025 10:24:24 +0000
Message-ID: <469552.patch.36717c58855f@nixpkgs.nixlore.dev>
In-Reply-To: <469552@nixpkgs.nixlore.dev>
References: <469552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469552/commits/36717c58855f1982cbc63aab880596de1a4985fb
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

withJava was originally defaulted to false in 1a4bb0ef9b4abc14325541ce2f145c364838de12
the closure size is no longer significantly larger (41MB vs 45MB)

withAACS has defaulted to false since the package's inception in 2012
with no explanation. 383ec69fb68ed9782f2dc758bd479680f233a341

withBDplus has defaulted to false since it was added in 2015
with no explanation. a5fc6f702e0ed5fca2b171ea3c5dcb6f9da8dfb4
---
 pkgs/by-name/li/libbluray/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libbluray/package.nix b/pkgs/by-name/li/libbluray/package.nix
index 7139008ec761..69cb3aa24e74 100644
--- a/pkgs/by-name/li/libbluray/package.nix
+++ b/pkgs/by-name/li/libbluray/package.nix
@@ -1,19 +1,18 @@
 {
   lib,
-  callPackage,
   stdenv,
   fetchurl,
   pkg-config,
   fontconfig,
   meson,
   ninja,
-  withJava ? false,
+  withJava ? !stdenv.hostPlatform.isStatic,
   jdk21, # Newer JDK's depend on a release with a fix for https://code.videolan.org/videolan/libbluray/-/issues/46
   ant,
   stripJavaArchivesHook,
-  withAACS ? false,
+  withAACS ? true,
   libaacs,
-  withBDplus ? false,
+  withBDplus ? true,
   libbdplus,
   withMetadata ? true,
   libxml2,
