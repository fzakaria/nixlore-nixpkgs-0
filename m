From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/25] libedgetpu: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 01:50:58 +0000
Message-ID: <488549.patch.fde063cadde2@nixpkgs.nixlore.dev>
In-Reply-To: <488549@nixpkgs.nixlore.dev>
References: <488549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488549/commits/fde063cadde228d9d3bac9f4f0c2018650875c19
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libedgetpu/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libedgetpu/package.nix b/pkgs/by-name/li/libedgetpu/package.nix
index fc5911ffb120..7fc12afe8f19 100644
--- a/pkgs/by-name/li/libedgetpu/package.nix
+++ b/pkgs/by-name/li/libedgetpu/package.nix
@@ -14,7 +14,9 @@ let
   flatbuffers_23_5_26 = flatbuffers.overrideAttrs (oldAttrs: rec {
     version = "23.5.26";
     cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [ "-DFLATBUFFERS_BUILD_SHAREDLIB=ON" ];
-    NIX_CXXSTDLIB_COMPILE = "-std=c++17";
+    env = (oldAttrs.env or { }) // {
+      NIX_CXXSTDLIB_COMPILE = "-std=c++17";
+    };
     configureFlags = (oldAttrs.configureFlags or [ ]) ++ [ "--enable-shared" ];
     src = fetchFromGitHub {
       owner = "google";
@@ -67,13 +69,15 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ xxd ];
 
-  NIX_CXXSTDLIB_COMPILE = "-std=c++17";
+  env = {
+    NIX_CXXSTDLIB_COMPILE = "-std=c++17";
 
-  TFROOT = fetchFromGitHub {
-    owner = "tensorflow";
-    repo = "tensorflow";
-    rev = "v2.16.1";
-    hash = "sha256-UPvK5Kc/FNVJq3FchN5IIBBObvcHtAPVv0ARzWzA35M=";
+    TFROOT = fetchFromGitHub {
+      owner = "tensorflow";
+      repo = "tensorflow";
+      rev = "v2.16.1";
+      hash = "sha256-UPvK5Kc/FNVJq3FchN5IIBBObvcHtAPVv0ARzWzA35M=";
+    };
   };
 
   enableParallelBuilding = true;
