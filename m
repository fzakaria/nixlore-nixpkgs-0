From: "Philipp Mildenberger" <philipp@mildenberger.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] potreeconverter: fix build with cmake 4
Date: Wed, 08 Oct 2025 12:47:48 +0000
Message-ID: <449912.patch.a4f02d8f6366@nixpkgs.nixlore.dev>
In-Reply-To: <449912@nixpkgs.nixlore.dev>
References: <449912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449912/commits/a4f02d8f63668c4dadc0af2977c38f4910583102
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/potreeconverter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/potreeconverter/package.nix b/pkgs/by-name/po/potreeconverter/package.nix
index 240df12965be..d89b30b9ea81 100644
--- a/pkgs/by-name/po/potreeconverter/package.nix
+++ b/pkgs/by-name/po/potreeconverter/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation {
     cmake
   ];
 
+  cmakeFlags = [ (lib.strings.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5") ];
+
   postPatch = ''
     runHook prePatch
 
