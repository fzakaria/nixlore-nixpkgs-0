From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] awesome: Fix build with CMake 4
Date: Mon, 06 Oct 2025 10:58:44 +0000
Message-ID: <449097.patch.72bf2817499d@nixpkgs.nixlore.dev>
In-Reply-To: <449097@nixpkgs.nixlore.dev>
References: <449097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449097/commits/72bf2817499dd2b68105491ce3c831841165ebfc
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/308175020/nixlog/12
---
 pkgs/applications/window-managers/awesome/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index b7be83f5d33c..d5eacb64857a 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -72,6 +72,14 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  # Fix build with CMake 4
+  # https://github.com/awesomeWM/awesome/pull/4030#issuecomment-3370822668
+  postPatch = ''
+    substituteInPlace {,tests/examples/}CMakeLists.txt \
+      --replace-fail 'cmake_minimum_required(VERSION 3.0.0)' 'cmake_minimum_required(VERSION 3.10)' \
+      --replace-warn 'cmake_policy(VERSION 2.6)' 'cmake_policy(VERSION 3.10)'
+  '';
+
   nativeBuildInputs = [
     cmake
     doxygen
