From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libuinputplus: fix build with cmake4
Date: Tue, 21 Oct 2025 22:35:32 +0000
Message-ID: <454375.patch.6885524b6a57@nixpkgs.nixlore.dev>
In-Reply-To: <454375@nixpkgs.nixlore.dev>
References: <454375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454375/commits/6885524b6a57a80bed0a706805e2a4895af79388
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libuinputplus/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libuinputplus/package.nix b/pkgs/by-name/li/libuinputplus/package.nix
index 0371a66131d0..1541a52b32a7 100644
--- a/pkgs/by-name/li/libuinputplus/package.nix
+++ b/pkgs/by-name/li/libuinputplus/package.nix
@@ -25,6 +25,11 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.0)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = with lib; {
     inherit (src.meta) homepage;
     description = "Easy-to-use uinput library in C++";
