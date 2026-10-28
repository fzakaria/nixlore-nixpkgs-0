From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wesnoth{,-devel}: build translations
Date: Wed, 28 Oct 2026 13:57:28 +0000
Message-ID: <580067.patch.f83d34f90179@nixpkgs.nixlore.dev>
In-Reply-To: <580067@nixpkgs.nixlore.dev>
References: <580067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580067/commits/f83d34f90179a06961cdec1285ff00341265b756
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wesnoth/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
index 1e95e0f562dc..433273b6f713 100644
--- a/pkgs/by-name/we/wesnoth/package.nix
+++ b/pkgs/by-name/we/wesnoth/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
+  python3,
   SDL2,
   SDL2_image,
   SDL2_mixer,
@@ -75,6 +76,9 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
+    # translations are only built when both are found
+    gettext
+    python3
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ makeBinaryWrapper ];
 
