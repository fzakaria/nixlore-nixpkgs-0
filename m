From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sc2-headless: fix map unpacking under structuredAttrs
Date: Mon, 28 Sep 2026 17:30:14 +0000
Message-ID: <567952.patch.6f0db36135a2@nixpkgs.nixlore.dev>
In-Reply-To: <567952@nixpkgs.nixlore.dev>
References: <567952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567952/commits/6f0db36135a2c526650592a73eaf3bd62d8801e6
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sc2-headless/maps.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/sc2-headless/maps.nix b/pkgs/by-name/sc/sc2-headless/maps.nix
index 2552397c5fdd..120d2e802825 100644
--- a/pkgs/by-name/sc/sc2-headless/maps.nix
+++ b/pkgs/by-name/sc/sc2-headless/maps.nix
@@ -13,8 +13,9 @@ let
     else
       assert licenseAccepted;
       args:
-      (fetchzip args).overrideAttrs (old: {
-        UNZIP = "-j -P iagreetotheeula";
+      (fetchzip args).overrideAttrs (_: {
+        # unzip takes the password as an argument, not from the environment.
+        unpackCmd = ''unzip -j -P iagreetotheeula "$curSrc"'';
       });
 in
 {
