From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mautrix-meta: add version test
Date: Tue, 17 Nov 2026 05:56:01 +0000
Message-ID: <589344.patch.da7613998865@nixpkgs.nixlore.dev>
In-Reply-To: <589344@nixpkgs.nixlore.dev>
References: <589344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589344/commits/da7613998865981ab301c6645032fbf7959dc31e
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-meta/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ma/mautrix-meta/package.nix b/pkgs/by-name/ma/mautrix-meta/package.nix
index 6e7207d687e6..34edd30d809f 100644
--- a/pkgs/by-name/ma/mautrix-meta/package.nix
+++ b/pkgs/by-name/ma/mautrix-meta/package.nix
@@ -5,6 +5,8 @@
   lib,
   nixosTests,
   olm,
+  testers,
+  mautrix-meta,
   # This option enables the use of an experimental pure-Go implementation of the
   # Olm protocol instead of libolm for end-to-end encryption. Using goolm is not
   # recommended by the mautrix developers, but they are interested in people
@@ -48,6 +50,11 @@ buildGoModule (finalAttrs: {
         mautrix-meta-postgres
         mautrix-meta-sqlite
         ;
+
+      version = testers.testVersion {
+        package = mautrix-meta;
+        version = "v${finalAttrs.version}";
+      };
     };
 
     updateScript = nix-update-script { };
