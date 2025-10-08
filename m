From: "kylosus" <jokersus.cava@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xss-lock: Patch cmake version for v4 compatibility
Date: Wed, 08 Oct 2025 11:54:26 +0000
Message-ID: <449882.patch.336ad471ae07@nixpkgs.nixlore.dev>
In-Reply-To: <449882@nixpkgs.nixlore.dev>
References: <449882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449882/commits/336ad471ae076e36519ce0e4ca9c4210eb21570d
X-GitHub-Login: kylosus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xss-lock/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/xs/xss-lock/package.nix b/pkgs/by-name/xs/xss-lock/package.nix
index 4e8931f6e068..a955fff286f9 100644
--- a/pkgs/by-name/xs/xss-lock/package.nix
+++ b/pkgs/by-name/xs/xss-lock/package.nix
@@ -37,6 +37,13 @@ stdenv.mkDerivation {
     xcbutil
   ];
 
+  # See https://github.com/NixOS/nixpkgs/issues/445447
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 2.8)" \
+      "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   passthru.tests = { inherit (nixosTests) xss-lock; };
 
   meta = with lib; {
