From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owl: fix build with cmake4
Date: Thu, 23 Oct 2025 22:49:14 +0000
Message-ID: <455053.patch.cb8251d29048@nixpkgs.nixlore.dev>
In-Reply-To: <455053@nixpkgs.nixlore.dev>
References: <455053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455053/commits/cb8251d29048fd14dc3961bddc80fb37299f8827
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owl/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ow/owl/package.nix b/pkgs/by-name/ow/owl/package.nix
index 1b8ba893537b..90f13b54b42b 100644
--- a/pkgs/by-name/ow/owl/package.nix
+++ b/pkgs/by-name/ow/owl/package.nix
@@ -27,6 +27,13 @@ stdenv.mkDerivation {
     libpcap
   ];
 
+  postPatch = ''
+    substituteInPlace googletest/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.8)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace googletest/{googlemock,googletest}/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.6.4)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = with lib; {
     description = "Open Apple Wireless Direct Link (AWDL) implementation written in C";
     homepage = "https://owlink.org/";
