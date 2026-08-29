From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] keypunch: set mesonBuildType
Date: Sat, 29 Aug 2026 16:22:13 +0000
Message-ID: <557740.patch.e852dbc2217b@nixpkgs.nixlore.dev>
In-Reply-To: <557740@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740/commits/e852dbc2217bdcce807cf3970bdd6c0cde0a97e2
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keypunch/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ke/keypunch/package.nix b/pkgs/by-name/ke/keypunch/package.nix
index ed15ad19fccb..a48a50461598 100644
--- a/pkgs/by-name/ke/keypunch/package.nix
+++ b/pkgs/by-name/ke/keypunch/package.nix
@@ -54,6 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ libadwaita ];
 
+  # Required to avoid building with development assets.
+  # See https://github.com/bragefuglseth/keypunch/blob/v7.0/meson.build#L18-L21
+  mesonBuildType = "release";
+
   passthru = {
     updateScript = nix-update-script { };
   };
