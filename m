From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] fetchgit: provide expectDrvArgs
Date: Sat, 15 Nov 2025 20:12:27 +0000
Message-ID: <462034.patch.2d1e0f9d059e@nixpkgs.nixlore.dev>
In-Reply-To: <462034@nixpkgs.nixlore.dev>
References: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034/commits/2d1e0f9d059e1baa10a9803a0044154505636cc6
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 990e6c6f9889..94364dded2f3 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -40,6 +40,8 @@ in
 
 lib.makeOverridable (
   lib.extendMkDerivation {
+    calculateExpectDrvArgs = true;
+
     constructDrv = stdenvNoCC.mkDerivation;
 
     excludeDrvArgNames = [
