From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] protobuf: use separate outputs
Date: Sun, 06 Sep 2026 17:14:47 +0000
Message-ID: <560607.patch.41d426db5b9b@nixpkgs.nixlore.dev>
In-Reply-To: <560607@nixpkgs.nixlore.dev>
References: <560607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560607/commits/41d426db5b9b0e9f4157fbf433ecc0ec16ebf0aa
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/generic.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index 45db4049d10a..08c2ac50cad5 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -37,6 +37,12 @@ stdenv.mkDerivation (finalAttrs: {
     inherit hash;
   };
 
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
+
   patches =
     lib.optionals (lib.versionOlder version "22") [
       # fix protobuf-targets.cmake installation paths, and allow for CMAKE_INSTALL_LIBDIR to be absolute
