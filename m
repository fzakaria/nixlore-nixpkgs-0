From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] keepassxc: fix CVE-2026-69150
Date: Sat, 31 Oct 2026 03:21:31 +0000
Message-ID: <581250.patch.cc5c0c4a4113@nixpkgs.nixlore.dev>
In-Reply-To: <581250@nixpkgs.nixlore.dev>
References: <581250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581250/commits/cc5c0c4a4113392e6b7bdd1b29cf290e13429e22
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1b2cf585dabdd27a02bfde2b1bba2194b6bb3f53)

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/ke/keepassxc/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index eb4c35ff9cbe..8f4ff115fb15 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   libsForQt5,
 
@@ -61,7 +62,15 @@ stdenv.mkDerivation (finalAttrs: {
       ];
     };
 
-  patches = [ ./darwin-remove-macdeployqt.patch ];
+  patches = [
+    ./darwin-remove-macdeployqt.patch
+
+    (fetchpatch2 {
+      name = "CVE-2026-69150.patch";
+      url = "https://github.com/keepassxreboot/keepassxc/commit/6a534f38c61295d60b0e937739a12511e76dbfeb.patch?full_index=1";
+      hash = "sha256-izHjFIqtBcMXK3XMPvSKv1d/1I5It59ClGrrcCz6lL4=";
+    })
+  ];
 
   # Upstream develops against a build of PCSC from Xcode.
   # The types are incompatible with nixpkgs pcsclite.
