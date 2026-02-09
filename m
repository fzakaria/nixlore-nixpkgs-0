From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/51] xca: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:42:06 +0000
Message-ID: <488870.patch.4ab85af3fb64@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/4ab85af3fb6498324b187178652d666967901adb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xca/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xc/xca/package.nix b/pkgs/by-name/xc/xca/package.nix
index 1a80b02a34fd..bd6a99dbffc4 100644
--- a/pkgs/by-name/xc/xca/package.nix
+++ b/pkgs/by-name/xc/xca/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Needed for qcollectiongenerator (see https://github.com/NixOS/nixpkgs/pull/92710)
-  QT_PLUGIN_PATH = "${qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}";
+  env.QT_PLUGIN_PATH = "${qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}";
 
   enableParallelBuilding = true;
 
