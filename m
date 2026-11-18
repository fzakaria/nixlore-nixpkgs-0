From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] f3d: unbreak darwin build
Date: Wed, 18 Nov 2026 19:31:10 +0000
Message-ID: <590036.patch.0c4563ae7978@nixpkgs.nixlore.dev>
In-Reply-To: <590036@nixpkgs.nixlore.dev>
References: <590036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590036/commits/0c4563ae7978529e15dd4b722b2d5e0cbf18aab4
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f3/f3d/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
index 74932a962084..f4726f8103ae 100644
--- a/pkgs/by-name/f3/f3d/package.nix
+++ b/pkgs/by-name/f3/f3d/package.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
     "-DF3D_PLUGIN_BUILD_USD=ON"
   ];
 
-  postInstall = ''
+  postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     substituteInPlace $out/share/thumbnailers/f3d-plugin-*.thumbnailer \
       --replace-fail "TryExec=f3d" "TryExec=$out/bin/f3d" \
       --replace-fail "Exec=f3d" "Exec=$out/bin/f3d"
