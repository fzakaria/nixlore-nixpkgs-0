From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qalculate-gtk: fix build by removing already applied patch
Date: Thu, 28 May 2026 19:07:34 +0000
Message-ID: <525322.patch.8927bc2ba352@nixpkgs.nixlore.dev>
In-Reply-To: <525322@nixpkgs.nixlore.dev>
References: <525322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525322/commits/8927bc2ba352c2479125cccbf6f22c9fc5db2de3
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qa/qalculate-gtk/package.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/by-name/qa/qalculate-gtk/package.nix b/pkgs/by-name/qa/qalculate-gtk/package.nix
index 1ece0819d853..10b9574fdb50 100644
--- a/pkgs/by-name/qa/qalculate-gtk/package.nix
+++ b/pkgs/by-name/qa/qalculate-gtk/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   pkg-config,
   libqalculate,
@@ -24,16 +23,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-EVDbpE/T5EvKK/fTNSDbMFMQR+uamiXo7yjv9Se09w4=";
   };
 
-  patches = [
-    # Is meaningfull only for Darwin but is better applying unconditionally.
-    # Can be removed in 5.11 probably, see:
-    # https://github.com/Qalculate/qalculate-gtk/pull/705
-    (fetchpatch {
-      url = "https://github.com/Qalculate/qalculate-gtk/commit/2f1b6a32d98f122d44d158c20f79a5b9aaf9669f.patch";
-      hash = "sha256-v9T8wWvqlI9l6BUszf/575qmoFvh88Cdj/m2XqV8Q4k=";
-    })
-  ];
-
   hardeningDisable = [ "format" ];
 
   nativeBuildInputs = [
