From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lomiri.lomiri-indicator-network: Change C++ standard to C++17 & fix compat with it
Date: Fri, 18 Jul 2025 22:17:58 +0000
Message-ID: <426506.patch.d00d0d9339f9@nixpkgs.nixlore.dev>
In-Reply-To: <426506@nixpkgs.nixlore.dev>
References: <426506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426506/commits/d00d0d9339f95cc15e52cece877cb907fc9e85a6
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTest 1.17.0 demands it.
---
 .../lomiri/services/lomiri-indicator-network/default.nix  | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/desktops/lomiri/services/lomiri-indicator-network/default.nix b/pkgs/desktops/lomiri/services/lomiri-indicator-network/default.nix
index 46acb122cf4c..2b8e5d556e81 100644
--- a/pkgs/desktops/lomiri/services/lomiri-indicator-network/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-indicator-network/default.nix
@@ -49,6 +49,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+    # GTest needs C++17
+    # std::multimap in C++17 is not happy with this not being const
+    # Remove when https://gitlab.com/ubports/development/core/lomiri-indicator-network/-/merge_requests/134 merged & in release
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'CMAKE_CXX_STANDARD 14' 'CMAKE_CXX_STANDARD 17'
+    substituteInPlace src/indicator/nmofono/wwan/wwan-link.h \
+      --replace-fail 'bool operator()(int lhs, int rhs)' 'bool operator()(int lhs, int rhs) const'
+
     # Override original prefixes
     substituteInPlace data/CMakeLists.txt \
       --replace-fail 'pkg_get_variable(DBUS_SESSION_BUS_SERVICES_DIR dbus-1 session_bus_services_dir)' 'pkg_get_variable(DBUS_SESSION_BUS_SERVICES_DIR dbus-1 session_bus_services_dir DEFINE_VARIABLES datadir=''${CMAKE_INSTALL_FULL_SYSCONFDIR})' \
