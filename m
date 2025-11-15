From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] fetchzip: provide expectDrvArgs
Date: Sat, 15 Nov 2025 20:12:26 +0000
Message-ID: <462034.patch.7c98d452c884@nixpkgs.nixlore.dev>
In-Reply-To: <462034@nixpkgs.nixlore.dev>
References: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034/commits/7c98d452c8847fef863e1082de5cc2c5ad9a4be6
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchzip/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index 4878ece47f76..67566836a635 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -15,6 +15,8 @@
 }:
 
 lib.extendMkDerivation {
+  calculateExpectDrvArgs = true;
+
   constructDrv = fetchurl;
 
   excludeDrvArgNames = [
