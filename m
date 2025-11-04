From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libzim: 9.3.0 -> 9.4.0
Date: Tue, 04 Nov 2025 17:14:59 +0000
Message-ID: <458528.patch.9a0ca1f1ed84@nixpkgs.nixlore.dev>
In-Reply-To: <458528@nixpkgs.nixlore.dev>
References: <458528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458528/commits/9a0ca1f1ed84c7841581730f79cc2c8aabea1d00
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libzim/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/libzim/package.nix b/pkgs/by-name/li/libzim/package.nix
index c6a208815cfd..e400c968a1ea 100644
--- a/pkgs/by-name/li/libzim/package.nix
+++ b/pkgs/by-name/li/libzim/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   icu,
   meson,
   ninja,
@@ -15,24 +14,15 @@
 
 stdenv.mkDerivation rec {
   pname = "libzim";
-  version = "9.3.0";
+  version = "9.4.0";
 
   src = fetchFromGitHub {
     owner = "openzim";
     repo = "libzim";
     tag = version;
-    hash = "sha256-DZiFeZ2ry3JpXDs3mvf0q7diwhkjQ2730KQkDQPbgcY=";
+    hash = "sha256-BRW6z+ugHQNsiPa7Ay7XSYsKV38fTCOwmCm0EbsLoxA=";
   };
 
-  patches = [
-    # Upstream patch for ICU76 compatibility.
-    # https://github.com/openzim/libzim/pull/936
-    (fetchpatch {
-      url = "https://github.com/openzim/libzim/commit/4a42b3c6971c9534b104f48f6d13db8630a97d2f.patch";
-      hash = "sha256-FjaGZ2bI1ROLg3rvWIGLbVoImGr51MbWjbBj+lGj1rs=";
-    })
-  ];
-
   nativeBuildInputs = [
     ninja
     meson
