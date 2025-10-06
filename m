From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maim: 5.8.0 -> 5.8.1
Date: Mon, 06 Oct 2025 23:02:32 +0000
Message-ID: <449283.patch.cd67dd4238ce@nixpkgs.nixlore.dev>
In-Reply-To: <449283@nixpkgs.nixlore.dev>
References: <449283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449283/commits/cd67dd4238cea61fe4a86599465fde357a08996b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maim/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ma/maim/package.nix b/pkgs/by-name/ma/maim/package.nix
index eca2e188eba1..e2719e11d978 100644
--- a/pkgs/by-name/ma/maim/package.nix
+++ b/pkgs/by-name/ma/maim/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   zlib,
@@ -23,13 +22,13 @@
 
 stdenv.mkDerivation rec {
   pname = "maim";
-  version = "5.8.0";
+  version = "5.8.1";
 
   src = fetchFromGitHub {
     owner = "naelstrof";
     repo = "maim";
     rev = "v${version}";
-    sha256 = "sha256-/tZqSJnKe8GiffSz9VIFKuxMktRld+hA4ZWP4TZQrlg=";
+    hash = "sha256-bbjV3+41cxAlKCEd1/nvnZ19GhctWOr5Lu4X+Vg3EAk=";
   };
 
   nativeBuildInputs = [
@@ -53,15 +52,6 @@ stdenv.mkDerivation rec {
     icu
   ];
 
-  patches = [
-    # Use C++17 as required by icu
-    (fetchpatch {
-      name = "maim-c++-17.patch";
-      url = "https://github.com/naelstrof/maim/commit/e7fe09b6734baeb59081b8805be542c92178cf0f.patch";
-      sha256 = "0z9zvrr8msfli88jmhxm5knysi385s48j2w7zpacc7qhf4c5zh8c";
-    })
-  ];
-
   doCheck = false;
 
   meta = {
