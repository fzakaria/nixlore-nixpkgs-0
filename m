From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] azure-cli-extensions.confcom: set linux only
Date: Wed, 17 Sep 2025 16:20:55 +0000
Message-ID: <443796.patch.d7bd4ef4e0c1@nixpkgs.nixlore.dev>
In-Reply-To: <443796@nixpkgs.nixlore.dev>
References: <443796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443796/commits/d7bd4ef4e0c1028b3e13c704ba1dec04146740ad
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index d3c8681219f1..322ad2cb34c1 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -188,7 +188,10 @@
     postInstall = ''
       chmod +x $out/${python3.sitePackages}/azext_confcom/bin/genpolicy-linux
     '';
-    meta.maintainers = with lib.maintainers; [ miampf ];
+    meta = {
+      maintainers = with lib.maintainers; [ miampf ];
+      platforms = lib.platforms.linux; # confcom is linux only
+    };
   };
 
   containerapp = mkAzExtension rec {
