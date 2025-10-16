From: "Redhawk18" <redhawk76767676@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencolorio: disable ffp-contract due to failing tests on march builds
Date: Thu, 16 Oct 2025 18:29:17 +0000
Message-ID: <452672.patch.fecb61db25ff@nixpkgs.nixlore.dev>
In-Reply-To: <452672@nixpkgs.nixlore.dev>
References: <452672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452672/commits/fecb61db25ffff21046c3e046cb12f8f3891c7bd
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencolorio/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
index 97bab2a6df9a..963d642fa0ad 100644
--- a/pkgs/development/libraries/opencolorio/default.nix
+++ b/pkgs/development/libraries/opencolorio/default.nix
@@ -67,6 +67,9 @@ stdenv.mkDerivation rec {
     openexr
   ];
 
+  # Gcc blindly tries to optimize all float operations instead of just marked ones.
+  # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=122304
+  CXXFLAGS = "-ffp-contract=on";
   cmakeFlags = [
     "-DOCIO_INSTALL_EXT_PACKAGES=NONE"
     "-DOCIO_USE_SSE2NEON=OFF"
