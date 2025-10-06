From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openmvg: fix cmake compatibility
Date: Mon, 06 Oct 2025 12:20:00 +0000
Message-ID: <449115.patch.ffef8561a1dc@nixpkgs.nixlore.dev>
In-Reply-To: <449115@nixpkgs.nixlore.dev>
References: <449115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449115/commits/ffef8561a1dcf432bd7b97cef63aba89c7e486c5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmvg/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openmvg/package.nix b/pkgs/by-name/op/openmvg/package.nix
index a412cfaafa25..82d6951ad55f 100644
--- a/pkgs/by-name/op/openmvg/package.nix
+++ b/pkgs/by-name/op/openmvg/package.nix
@@ -67,6 +67,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "COINUTILS_INCLUDE_DIR_HINTS" "${lib.getDev coin-utils}/include")
     (lib.cmakeFeature "LEMON_INCLUDE_DIR_HINTS" "${lib.getDev lemon-graph}/include")
     (lib.cmakeFeature "OSI_INCLUDE_DIR_HINTS" "${lib.getDev osi}/include")
+
+    # Compatibility with CMake < 3.5 has been removed from CMake.
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
   ]
   ++ lib.optionals enableShared [
     (lib.cmakeBool "OpenMVG_BUILD_SHARED" true)
