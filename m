From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openomf: fix build with cmake 4
Date: Tue, 07 Oct 2025 23:03:03 +0000
Message-ID: <449697.patch.bbea0630e79b@nixpkgs.nixlore.dev>
In-Reply-To: <449697@nixpkgs.nixlore.dev>
References: <449697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449697/commits/bbea0630e79b019c00e4a8971085245b2aeb0b92
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openomf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openomf/package.nix b/pkgs/by-name/op/openomf/package.nix
index 4afd2412cbc0..07ff7d66ccc7 100644
--- a/pkgs/by-name/op/openomf/package.nix
+++ b/pkgs/by-name/op/openomf/package.nix
@@ -67,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  cmakeFlags = [ (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10") ];
+
   postInstall = ''
     mkdir -p $out/share/icons/hicolor/256x256/apps
     unzip -j ${assets} -d $out/share/games/openomf
