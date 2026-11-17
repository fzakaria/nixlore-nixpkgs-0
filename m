From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mautrix-whatsapp: add version test
Date: Tue, 17 Nov 2026 05:30:31 +0000
Message-ID: <589333.patch.3245481f905e@nixpkgs.nixlore.dev>
In-Reply-To: <589333@nixpkgs.nixlore.dev>
References: <589333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589333/commits/3245481f905e0a11566618048dbdbd336ef24772
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-whatsapp/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mautrix-whatsapp/package.nix b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
index 86bc8d2fa1bb..c2eaa5abc21e 100644
--- a/pkgs/by-name/ma/mautrix-whatsapp/package.nix
+++ b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
@@ -3,6 +3,8 @@
   nix-update-script,
   buildGoModule,
   fetchFromGitHub,
+  testers,
+  mautrix-whatsapp,
   olm,
   # This option enables the use of an experimental pure-Go implementation of
   # the Olm protocol instead of libolm for end-to-end encryption. Using goolm
@@ -36,7 +38,13 @@ buildGoModule (finalAttrs: {
     "main.Tag=${finalAttrs.tag}"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = mautrix-whatsapp;
+      version = "v${finalAttrs.version}";
+    };
+  };
 
   meta = {
     homepage = "https://github.com/mautrix/whatsapp";
