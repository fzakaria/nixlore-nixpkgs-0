From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_argc:_only_set_`$LOCALE=5FARCHIVE`_if_we=E2=80=99re?= =?utf-8?q?_running_the_tests?=
Date: Fri, 26 Jun 2026 07:00:05 +0000
Message-ID: <535513.patch.34045fbc40cd@nixpkgs.nixlore.dev>
In-Reply-To: <535513@nixpkgs.nixlore.dev>
References: <535513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535513/commits/34045fbc40cd4efff9760524f884f406b3b72613
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
index 845c341a2a5f..034cb0d210e9 100644
--- a/pkgs/by-name/ar/argc/package.nix
+++ b/pkgs/by-name/ar/argc/package.nix
@@ -42,9 +42,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     LANG = "C.UTF-8";
-  }
-  // lib.optionalAttrs (glibcLocales != null) {
-    LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
+    LOCALE_ARCHIVE = lib.optionalString (
+      finalAttrs.finalPackage.doInstallCheck && glibcLocales != null
+    ) "${glibcLocales}/lib/locale/locale-archive";
   };
 
   doInstallCheck = true;
