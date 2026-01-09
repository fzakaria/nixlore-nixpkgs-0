From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jetbrains: refactor some builder attributes
Date: Fri, 09 Jan 2026 23:58:59 +0000
Message-ID: <478575.patch.a6276debdd09@nixpkgs.nixlore.dev>
In-Reply-To: <478575@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575/commits/a6276debdd093131a7b96a1985c23972e771b988
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/builder/darwin.nix | 2 --
 pkgs/applications/editors/jetbrains/builder/linux.nix  | 5 ++---
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/builder/darwin.nix b/pkgs/applications/editors/jetbrains/builder/darwin.nix
index c2dc481648d5..cbff08c7a606 100644
--- a/pkgs/applications/editors/jetbrains/builder/darwin.nix
+++ b/pkgs/applications/editors/jetbrains/builder/darwin.nix
@@ -33,8 +33,6 @@ lib.extendMkDerivation {
 
       dontFixup = true;
 
-      plugins = [ ];
-
       installPhase = ''
         runHook preInstall
         APP_DIR="$out/Applications/${product}.app"
diff --git a/pkgs/applications/editors/jetbrains/builder/linux.nix b/pkgs/applications/editors/jetbrains/builder/linux.nix
index 44e97e5218de..5194df00de23 100644
--- a/pkgs/applications/editors/jetbrains/builder/linux.nix
+++ b/pkgs/applications/editors/jetbrains/builder/linux.nix
@@ -187,11 +187,10 @@ lib.extendMkDerivation {
         runHook postInstall
       '';
 
+      preferLocalBuild = !(finalAttrs.meta.license.free or true);
+
       meta = meta // {
         mainProgram = pname;
       };
-    }
-    // lib.optionalAttrs (!(meta.license.free or true)) {
-      preferLocalBuild = true;
     };
 }
