From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linux-pam: mark bad on static
Date: Mon, 11 Aug 2025 20:32:12 +0000
Message-ID: <432924.patch.28c2cbb0ff25@nixpkgs.nixlore.dev>
In-Reply-To: <432924@nixpkgs.nixlore.dev>
References: <432924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432924/commits/28c2cbb0ff25173fae671b657c9be8c182365109
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-pam/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index ab8dbd8dacbc..b8cc88f6e71c 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -114,5 +114,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Pluggable Authentication Modules, a flexible mechanism for authenticating user";
     platforms = lib.platforms.linux;
     license = lib.licenses.bsd3;
+    badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
   };
 })
