From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dbus-cpp.passthru.tests.pkg-config: Disable version check for current version
Date: Fri, 12 Sep 2025 09:03:40 +0000
Message-ID: <442308.patch.da253f9dd52e@nixpkgs.nixlore.dev>
In-Reply-To: <442308@nixpkgs.nixlore.dev>
References: <442308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442308/commits/da253f9dd52ec191365b114feb4e148522935df5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will hopefully get fixed by the next release, so do the check once version gets changed again.
---
 pkgs/by-name/db/dbus-cpp/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/db/dbus-cpp/package.nix b/pkgs/by-name/db/dbus-cpp/package.nix
index 0b234fb4d48d..64c051d6c136 100644
--- a/pkgs/by-name/db/dbus-cpp/package.nix
+++ b/pkgs/by-name/db/dbus-cpp/package.nix
@@ -94,7 +94,9 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests.pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
-      versionCheck = true;
+      # Not bumped for 5.0.5: https://gitlab.com/ubports/development/core/lib-cpp/dbus-cpp/-/issues/9
+      # Try again on next bump.
+      versionCheck = finalAttrs.version != "5.0.5";
     };
     updateScript = gitUpdater { };
   };
