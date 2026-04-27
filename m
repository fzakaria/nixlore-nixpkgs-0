From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] psysh: refactor
Date: Mon, 27 Apr 2026 09:53:54 +0000
Message-ID: <513966.patch.2507083ab591@nixpkgs.nixlore.dev>
In-Reply-To: <513966@nixpkgs.nixlore.dev>
References: <513966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513966/commits/2507083ab591f61f58e8f068f0a3f69b8ee1e707
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove a need for composerVendor

(cherry picked from commit 1343bd5dfaccfafa0f40083755ac0656f2e6f228)
---
 pkgs/by-name/ps/psysh/package.nix | 33 ++++++++-----------------------
 1 file changed, 8 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ps/psysh/package.nix b/pkgs/by-name/ps/psysh/package.nix
index dfdf6b973a0a..b2422addd523 100644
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
-    vendorHash = "sha256-REcymcAZoTZcSSrMcjIe14pICwSIw1WR4nHWgYFILzI=";
   };
 
+  vendorHash = "sha256-REcymcAZoTZcSSrMcjIe14pICwSIw1WR4nHWgYFILzI=";
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
