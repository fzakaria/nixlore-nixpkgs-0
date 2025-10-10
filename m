From: "Philipp Mildenberger" <philipp@mildenberger.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] LAStools: fix build with cmake 4
Date: Fri, 10 Oct 2025 15:30:26 +0000
Message-ID: <450710.patch.9529aba6b9d2@nixpkgs.nixlore.dev>
In-Reply-To: <450710@nixpkgs.nixlore.dev>
References: <450710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450710/commits/9529aba6b9d222850e09ac9ebff3d0ff4f5c2791
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/LAStools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/la/LAStools/package.nix b/pkgs/by-name/la/LAStools/package.nix
index 4a26359d0972..01fad7345a55 100644
--- a/pkgs/by-name/la/LAStools/package.nix
+++ b/pkgs/by-name/la/LAStools/package.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
     cmake
   ];
 
+  cmakeFlags = [ (lib.strings.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5") ];
+
   meta = with lib; {
     description = "Software for rapid LiDAR processing";
     homepage = "http://lastools.org/";
