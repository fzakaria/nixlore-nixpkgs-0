From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linux-pam: add meta.pkgConfigModules
Date: Mon, 23 Nov 2026 16:30:00 +0000
Message-ID: <592181.patch.c6b96408a3d9@nixpkgs.nixlore.dev>
In-Reply-To: <592181@nixpkgs.nixlore.dev>
References: <592181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592181/commits/c6b96408a3d972ab9db95a92c543fa006bc2ee67
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-pam/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index f8500bfac010..b6bf9f72ca14 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -158,5 +158,10 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "linux-pam" finalAttrs.version;
+    pkgConfigModules = [
+      "pamc"
+      "pam_misc"
+      "pam"
+    ];
   };
 })
