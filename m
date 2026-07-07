From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/47] rPackages.V8: unpin icu
Date: Tue, 07 Jul 2026 15:56:22 +0000
Message-ID: <539315.patch.2f8f40d2ead8@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/2f8f40d2ead843baeb6e46f774814853f33fcddd
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 1779651a3b87..e09299c5a80d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1126,7 +1126,9 @@ let
     ];
     V8 = with pkgs; [
       nodejs-slim_22.libv8
-      icu78 # use same icu version as in pkgs/development/web/nodejs/nodejs.nix
+      # This should be the same icu version as the one used by nodejs
+      # See: pkgs/development/web/nodejs/nodejs.nix
+      icu
     ];
     VariantAnnotation = with pkgs; [
       zlib.dev
