From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsystemtap: 5.3 -> 5.5
Date: Mon, 04 May 2026 05:18:57 +0000
Message-ID: <516335.patch.ea774ba3fa66@nixpkgs.nixlore.dev>
In-Reply-To: <516335@nixpkgs.nixlore.dev>
References: <516335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516335/commits/ea774ba3fa66d616f779b1e21cc9ccef4b6cdbd3
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Log: https://sourceware.org/git/?p=systemtap.git;a=shortlog;h=refs/tags/release-5.5
---
 pkgs/by-name/li/libsystemtap/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libsystemtap/package.nix b/pkgs/by-name/li/libsystemtap/package.nix
index 4fc1b26b34b0..21be558c3915 100644
--- a/pkgs/by-name/li/libsystemtap/package.nix
+++ b/pkgs/by-name/li/libsystemtap/package.nix
@@ -7,14 +7,14 @@
   elfutils,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libsystemtap";
-  version = "5.3";
+  version = "5.5";
 
   src = fetchgit {
     url = "git://sourceware.org/git/systemtap.git";
-    rev = "release-5.3";
-    hash = "sha256-W9iJ+hyowqgeq1hGcNQbvPfHpqY0Yt2W/Ng/4p6asxc=";
+    rev = "release-${finalAttrs.version}";
+    hash = "sha256-olN98hjIYZmQvI7Fn1v5ZwRl7yaCAPRGr2g33oMq7VQ=";
   };
 
   dontBuild = true;
@@ -43,4 +43,4 @@ stdenv.mkDerivation {
     badPlatforms = elfutils.meta.badPlatforms or [ ];
     maintainers = [ lib.maintainers.workflow ];
   };
-}
+})
