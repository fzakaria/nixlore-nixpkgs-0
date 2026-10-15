From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] phpPackages.castor: mark broken on php < 8.4
Date: Thu, 15 Oct 2026 15:27:54 +0000
Message-ID: <574504.patch.df1e2b3e4276@nixpkgs.nixlore.dev>
In-Reply-To: <574504@nixpkgs.nixlore.dev>
References: <574504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574504/commits/df1e2b3e42761a4a1d7bcfcf4cc6620b888c9dc7
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/castor/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/php-packages/castor/default.nix b/pkgs/development/php-packages/castor/default.nix
index 70cfdc11a957..8f5ef0efc5d8 100644
--- a/pkgs/development/php-packages/castor/default.nix
+++ b/pkgs/development/php-packages/castor/default.nix
@@ -44,5 +44,6 @@ php.buildComposerProject2 (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "castor";
+    broken = lib.versionOlder php.version "8.4";
   };
 })
