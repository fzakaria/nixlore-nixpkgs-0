From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/31] apache-flex-sdk: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:22:50 +0000
Message-ID: <516135.patch.ecaf3ef0db9e@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/ecaf3ef0db9ec914a0aeba5a5563eddaca3d3044
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-flex-sdk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apache-flex-sdk/package.nix b/pkgs/by-name/ap/apache-flex-sdk/package.nix
index 4c5b18d5abe0..80581ffe3acc 100644
--- a/pkgs/by-name/ap/apache-flex-sdk/package.nix
+++ b/pkgs/by-name/ap/apache-flex-sdk/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     shopt -s extglob
     for i in bin/!(aasdoc|acompc|amxmlc); do
-      substituteInPlace $i --replace "java " "${jre}/bin/java "
+      substituteInPlace $i --replace-fail "java " "${jre}/bin/java "
     done
   '';
 
