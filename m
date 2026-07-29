From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnupg: use specific pname for the minimal flavour
Date: Wed, 29 Jul 2026 06:31:08 +0000
Message-ID: <546974.patch.49eb902f241f@nixpkgs.nixlore.dev>
In-Reply-To: <546974@nixpkgs.nixlore.dev>
References: <546974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546974/commits/49eb902f241fdf0535acc92dab0e68db79b9f26e
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/24.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
index cdfbae4d9966..fb361920c215 100644
--- a/pkgs/tools/security/gnupg/24.nix
+++ b/pkgs/tools/security/gnupg/24.nix
@@ -36,7 +36,7 @@
 assert guiSupport -> !enableMinimal;
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "gnupg";
+  pname = "gnupg" + lib.optionalString enableMinimal "-minimal";
   version = "2.4.9";
 
   src = fetchurl {
