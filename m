From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/54] libressl: no with lib; in meta
Date: Mon, 20 Oct 2025 06:56:24 +0000
Message-ID: <453748.patch.e68505d8ba6e@nixpkgs.nixlore.dev>
In-Reply-To: <453748@nixpkgs.nixlore.dev>
References: <453748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453748/commits/e68505d8ba6ef91c65384b6b7065b4c73c5c3b84
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libressl/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index fe8731c0a38f..29be2facc0e8 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -86,10 +86,10 @@ let
         moveToOutput "share/man/man1/nc.1.gz" "$nc"
       '';
 
-      meta = with lib; {
+      meta = {
         description = "Free TLS/SSL implementation";
         homepage = "https://www.libressl.org";
-        license = with licenses; [
+        license = with lib.licenses; [
           publicDomain
           bsdOriginal
           bsd0
@@ -98,8 +98,8 @@ let
           isc
           openssl
         ];
-        platforms = platforms.all;
-        maintainers = with maintainers; [
+        platforms = lib.platforms.all;
+        maintainers = with lib.maintainers; [
           thoughtpolice
           fpletz
         ];
