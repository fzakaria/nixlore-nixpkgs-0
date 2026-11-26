From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convoyeur: use finalAttrs
Date: Thu, 26 Nov 2026 15:58:59 +0000
Message-ID: <593703.patch.be55414b9107@nixpkgs.nixlore.dev>
In-Reply-To: <593703@nixpkgs.nixlore.dev>
References: <593703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593703/commits/be55414b91078979cec2acda8be0d042930eadd4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convoyeur/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/convoyeur/package.nix b/pkgs/by-name/co/convoyeur/package.nix
index 364441399ee9..c9af2981630c 100644
--- a/pkgs/by-name/co/convoyeur/package.nix
+++ b/pkgs/by-name/co/convoyeur/package.nix
@@ -5,14 +5,14 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "convoyeur";
   version = "0.1.2";
 
   src = fetchFromCodeberg {
     owner = "classabbyamp";
     repo = "convoyeur";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-l4QAZJX9ht10cwqk/yckmrfdu46vYQlOeT1UtsT+SRY=";
   };
 
@@ -27,4 +27,4 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.liliq-p-11;
     maintainers = with lib.maintainers; [ lenny ];
   };
-}
+})
