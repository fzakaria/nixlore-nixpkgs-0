From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nip2: fix build with gcc 15
Date: Wed, 06 May 2026 06:59:47 +0000
Message-ID: <517158.patch.16ecf3195933@nixpkgs.nixlore.dev>
In-Reply-To: <517158@nixpkgs.nixlore.dev>
References: <517158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517158/commits/16ecf3195933686d94d9cdf0c88f8348f20553d6
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nip2/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ni/nip2/package.nix b/pkgs/by-name/ni/nip2/package.nix
index faf3ba81e236..18c70f7314bb 100644
--- a/pkgs/by-name/ni/nip2/package.nix
+++ b/pkgs/by-name/ni/nip2/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   pkg-config,
   glib,
   libxml2,
@@ -25,6 +26,19 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-t14m6z+5lPqpiOjgdDbKwqSWXCyrCL7zlo6BeoZtds0=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "do-not-redeclare-statfs.patch";
+      url = "https://github.com/libvips/nip2/commit/045268a78c40d7f546220504f971c728aebc00be.patch";
+      hash = "sha256-A17+/Vmjf0l1Jpl22VL11gj5m6oFB8DnvkH2EHiRTw8=";
+    })
+    (fetchpatch {
+      name = "declare-function-arguments-for-function-pointer.patch";
+      url = "https://github.com/libvips/nip2/commit/8c60c517b59f806da84d57cb1d083a213b811151.patch";
+      hash = "sha256-o5OHNSbUORGquhyCYCtGQTY74IfroByaa0UAXYsP484=";
+    })
+  ];
+
   nativeBuildInputs = [
     bison
     flex
