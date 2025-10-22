From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msgpuck: fix build with cmake4
Date: Wed, 22 Oct 2025 22:29:01 +0000
Message-ID: <454699.patch.0267f98888a6@nixpkgs.nixlore.dev>
In-Reply-To: <454699@nixpkgs.nixlore.dev>
References: <454699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454699/commits/0267f98888a66cac451cbaebd20c09fc3aeacb9e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msgpuck/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ms/msgpuck/package.nix b/pkgs/by-name/ms/msgpuck/package.nix
index 41fdca7052de..85cdb0859429 100644
--- a/pkgs/by-name/ms/msgpuck/package.nix
+++ b/pkgs/by-name/ms/msgpuck/package.nix
@@ -27,6 +27,13 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.5)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace test/CMakeLists.txt \
+      --replace-fail "cmake_policy(SET CMP0037 OLD)" "cmake_policy(SET CMP0037 NEW)"
+  '';
+
   meta = with lib; {
     description = "Simple and efficient MsgPack binary serialization library in a self-contained header file";
     homepage = "https://github.com/rtsisyk/msgpuck";
