From: "Victor Fuentes" <vlinkz@snowflakeos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] inja: include pkg-config pc file
Date: Mon, 23 Feb 2026 15:07:16 +0000
Message-ID: <493357.patch.1a8e0d654e9e@nixpkgs.nixlore.dev>
In-Reply-To: <493357@nixpkgs.nixlore.dev>
References: <493357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493357/commits/1a8e0d654e9ef60ea167048295ac1a4156a877d1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inja/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/in/inja/package.nix b/pkgs/by-name/in/inja/package.nix
index db06c68ef254..df593010d5c6 100644
--- a/pkgs/by-name/in/inja/package.nix
+++ b/pkgs/by-name/in/inja/package.nix
@@ -6,6 +6,7 @@
   nlohmann_json,
   doctest,
   callPackage,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,6 +20,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-P4XKz2FcMfP0HRMoEC2+RKE/ljZSpusUTDmF9Ao5txo=";
   };
 
+  patches = [
+    # https://github.com/pantor/inja/pull/317
+    (fetchpatch {
+      name = "cmake-install-pc.patch";
+      url = "https://github.com/pantor/inja/commit/ebb7aeb3ae49ccb49a642aaecb0d41483078b8bd.patch";
+      hash = "sha256-Cz0EbYwGwFcfhKd8lJzXDy2DpMAcHkz7EC/vVFV60c0=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
   propagatedBuildInputs = [ nlohmann_json ];
 
