From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripser: make use of `mkLicense`
Date: Wed, 11 Nov 2026 15:12:12 +0000
Message-ID: <586763.patch.c75f690e0dca@nixpkgs.nixlore.dev>
In-Reply-To: <586763@nixpkgs.nixlore.dev>
References: <586763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586763/commits/c75f690e0dcabde8b33c2169348ad9858b52f4a3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripser/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ri/ripser/package.nix b/pkgs/by-name/ri/ripser/package.nix
index 67ebcc82a29f..f75bebc21df9 100644
--- a/pkgs/by-name/ri/ripser/package.nix
+++ b/pkgs/by-name/ri/ripser/package.nix
@@ -59,12 +59,11 @@ stdenv.mkDerivation {
       with lib.licenses;
       AND [
         mit
-        {
+        (mkLicense {
+          shortName = "ripser";
           fullName = "Ripser extra clause";
           url = "https://github.com/Ripser/ripser/blob/v${version}/CONTRIBUTING.txt";
-          licenseType = "simple";
-          free = true;
-        }
+        })
       ];
     maintainers = with lib.maintainers; [ erikryb ];
     platforms = lib.platforms.linux;
