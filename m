From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] fetchurl: provide expectDrvArgs
Date: Sat, 15 Nov 2025 20:12:25 +0000
Message-ID: <462034.patch.c463cb1aa4eb@nixpkgs.nixlore.dev>
In-Reply-To: <462034@nixpkgs.nixlore.dev>
References: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034/commits/c463cb1aa4ebf50d4da41e8f76631dbc4dc40f25
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 8453c649a254..787363e911ec 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -126,6 +126,8 @@ let
 in
 
 lib.extendMkDerivation {
+  calculateExpectDrvArgs = true;
+
   constructDrv = stdenvNoCC.mkDerivation;
 
   excludeDrvArgNames = [
