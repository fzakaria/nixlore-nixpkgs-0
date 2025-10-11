From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] quick-lint-js: fix CMake 4 compatibility
Date: Sat, 11 Oct 2025 10:14:01 +0000
Message-ID: <450952.patch.e18d865bd60f@nixpkgs.nixlore.dev>
In-Reply-To: <450952@nixpkgs.nixlore.dev>
References: <450952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450952/commits/e18d865bd60f2200a578e871fff3052fc325ff99
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking: https://github.com/NixOS/nixpkgs/issues/445447
---
 pkgs/by-name/qu/quick-lint-js/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/qu/quick-lint-js/package.nix b/pkgs/by-name/qu/quick-lint-js/package.nix
index fb806943affc..5726d75fb124 100644
--- a/pkgs/by-name/qu/quick-lint-js/package.nix
+++ b/pkgs/by-name/qu/quick-lint-js/package.nix
@@ -24,6 +24,10 @@ let
 
     # Temporary workaround for https://github.com/NixOS/nixpkgs/pull/108496#issuecomment-1192083379
     (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
+
+    # CMake 4 dropped support of versions lower than 3.5,
+    # versions lower than 3.10 are deprecated.
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
   ];
 
   quick-lint-js-build-tools = buildPackages.stdenv.mkDerivation {
