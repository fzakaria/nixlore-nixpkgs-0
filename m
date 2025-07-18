From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] lomiri.biometryd: Change C++ standard to C++17
Date: Fri, 18 Jul 2025 22:17:56 +0000
Message-ID: <426506.patch.9a0680aa26de@nixpkgs.nixlore.dev>
In-Reply-To: <426506@nixpkgs.nixlore.dev>
References: <426506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426506/commits/9a0680aa26de5312f3de35d9b834e4dec6f705d4
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTest 1.17.0 demands it.
---
 pkgs/desktops/lomiri/services/biometryd/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/lomiri/services/biometryd/default.nix b/pkgs/desktops/lomiri/services/biometryd/default.nix
index 3c8e3cc2064e..a03b6fb5e7d9 100644
--- a/pkgs/desktops/lomiri/services/biometryd/default.nix
+++ b/pkgs/desktops/lomiri/services/biometryd/default.nix
@@ -40,6 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch =
     ''
+      # GTest needs C++17
+      # Remove when https://gitlab.com/ubports/development/core/biometryd/-/merge_requests/39 merged & in release
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'std=c++14' 'std=c++17'
+
       # Substitute systemd's prefix in pkg-config call
       substituteInPlace data/CMakeLists.txt \
         --replace-fail 'pkg_get_variable(SYSTEMD_SYSTEM_UNIT_DIR systemd systemdsystemunitdir)' 'pkg_get_variable(SYSTEMD_SYSTEM_UNIT_DIR systemd systemdsystemunitdir DEFINE_VARIABLES prefix=''${CMAKE_INSTALL_PREFIX})'
