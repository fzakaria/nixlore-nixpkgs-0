From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediaelch-qt5: fix build
Date: Sun, 12 Apr 2026 04:47:20 +0000
Message-ID: <509174.patch.7e971c2575ed@nixpkgs.nixlore.dev>
In-Reply-To: <509174@nixpkgs.nixlore.dev>
References: <509174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509174/commits/7e971c2575ed4939d4738e32257b9cb854076a62
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediaelch/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/me/mediaelch/package.nix b/pkgs/by-name/me/mediaelch/package.nix
index 1b4121976e7a..29adab944c09 100644
--- a/pkgs/by-name/me/mediaelch/package.nix
+++ b/pkgs/by-name/me/mediaelch/package.nix
@@ -78,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     HOME = "/tmp"; # for the font cache
     LANG = "C.UTF-8";
     QT_QPA_PLATFORM = "offscreen"; # the tests require a UI
+    QT_QPA_PLATFORM_PLUGIN_PATH = "${qt'.qtbase}/${qt'.qtbase.qtPluginPrefix}/platforms";
   };
 
   doCheck = true;
