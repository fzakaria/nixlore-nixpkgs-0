From: "Twingate Build Bot" <build-bot@twingate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twingate: 2025.310.174671 -> 2026.22.183156
Date: Fri, 23 Jan 2026 00:09:07 +0000
Message-ID: <482859.patch.f5b202103e6a@nixpkgs.nixlore.dev>
In-Reply-To: <482859@nixpkgs.nixlore.dev>
References: <482859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482859/commits/f5b202103e6a23be2a0f533888fa2cde8254e2ec
X-GitHub-Login: twingate-build-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twingate/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tw/twingate/package.nix b/pkgs/by-name/tw/twingate/package.nix
index 1bab8cce0607..cc98bc78339c 100644
--- a/pkgs/by-name/tw/twingate/package.nix
+++ b/pkgs/by-name/tw/twingate/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "twingate";
-  version = "2025.310.174671";
+  version = "2026.22.182963";
 
   src = fetchurl {
     url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
-    hash = "sha256-ZzOsXpjLBR447Kvo2kwy9y8TRm8Yp3EMlVx6vQU72jQ=";
+    hash = "sha256-tVGsZS8QBy78mPolBE8pSo2xnCXgC0L7K0xJJ2YT6FY=";
   };
 
   buildInputs = [
@@ -53,10 +53,11 @@ stdenv.mkDerivation rec {
 
   passthru.tests = { inherit (nixosTests) twingate; };
 
-  meta = {
+  meta = with lib; {
     description = "Twingate Client";
     homepage = "https://twingate.com";
-    license = lib.licenses.unfree;
+    license = licenses.unfree;
+    maintainers = with maintainers; [ tonyshkurenko ];
     platforms = [ "x86_64-linux" ];
   };
 }
