From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnet: modernize & make bashless
Date: Tue, 02 Dec 2025 17:22:22 +0000
Message-ID: <467210.patch.2cc4c0f386ab@nixpkgs.nixlore.dev>
In-Reply-To: <467210@nixpkgs.nixlore.dev>
References: <467210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467210/commits/2cc4c0f386abe2eba7e9167d54ad3220518b5f0c
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnet/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/li/libnet/package.nix b/pkgs/by-name/li/libnet/package.nix
index c8a6c712c1d6..c6d9ba2a8929 100644
--- a/pkgs/by-name/li/libnet/package.nix
+++ b/pkgs/by-name/li/libnet/package.nix
@@ -5,6 +5,7 @@
   autoconf,
   automake,
   libtool,
+  bash,
 }:
 
 stdenv.mkDerivation rec {
@@ -18,12 +19,24 @@ stdenv.mkDerivation rec {
     hash = "sha256-P3LaDMMNPyEnA8nO1Bm7H0mW/hVBr0cFdg+p2JmWcGI=";
   };
 
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  outputs = [
+    "out"
+    "lib"
+  ];
+
   nativeBuildInputs = [
     autoconf
     automake
     libtool
   ];
 
+  buildInputs = [
+    bash
+  ];
+
   preConfigure = "./autogen.sh";
 
   meta = with lib; {
