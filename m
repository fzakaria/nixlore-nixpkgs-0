From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psysh: refactor
Date: Tue, 10 Feb 2026 07:56:31 +0000
Message-ID: <488986.patch.1343bd5dfacc@nixpkgs.nixlore.dev>
In-Reply-To: <488986@nixpkgs.nixlore.dev>
References: <488986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488986/commits/1343bd5dfaccfafa0f40083755ac0656f2e6f228
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove a need for composerVendor
---
 pkgs/by-name/ps/psysh/package.nix | 33 ++++++++-----------------------
 1 file changed, 8 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ps/psysh/package.nix b/pkgs/by-name/ps/psysh/package.nix
index 71b4f2a0e422..eae0ff6b9f10 100644
--- a/pkgs/by-name/ps/psysh/package.nix
+++ b/pkgs/by-name/ps/psysh/package.nix
@@ -4,41 +4,24 @@
   php,
   versionCheckHook,
 }:
-
-let
+php.buildComposerProject2 (finalAttrs: {
   pname = "psysh";
   version = "0.12.19";
 
   src = fetchFromGitHub {
     owner = "bobthecow";
     repo = "psysh";
-    tag = "v${version}";
-    hash = "sha256-Gdye6+fdqqxgHqq79XJgSkywP1IMMAIVexh0kEol0Jw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-j2AcpbptbsdK/GOIuglMBwklTZSAEa8oD7g/H9oibUo=";
     forceFetchGit = true;
-  };
-in
-php.buildComposerProject2 (finalAttrs: {
-  inherit
-    pname
-    version
-    src
-    ;
-
-  composerVendor = php.mkComposerVendor {
-    inherit
-      src
-      version
-      pname
-      ;
-
-    preConfigure = ''
-      cp build/composer.json .
-      cp build/composer.lock .
+    postFetch = ''
+      cp $out/build/composer.json $out/
+      cp $out/build/composer.lock $out/
     '';
-
-    vendorHash = "sha256-MbYMFQVUmRAV7qttJBEJxzimeFIA0K8wbrwC9yDirf8=";
   };
 
+  vendorHash = "sha256-MbYMFQVUmRAV7qttJBEJxzimeFIA0K8wbrwC9yDirf8=";
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
