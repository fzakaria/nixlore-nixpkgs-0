From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: modernize
Date: Thu, 05 Nov 2026 04:54:36 +0000
Message-ID: <583467.patch.0ee2123cdc86@nixpkgs.nixlore.dev>
In-Reply-To: <583467@nixpkgs.nixlore.dev>
References: <583467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583467/commits/0ee2123cdc86ebd67e6c854e6edb31645be03f78
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 pkgs/by-name/te/terraform/package.nix | 28 ++++++++++++---------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
index 00d4d93b6e93..37ff0c49288f 100644
--- a/pkgs/by-name/te/terraform/package.nix
+++ b/pkgs/by-name/te/terraform/package.nix
@@ -6,6 +6,8 @@
   makeWrapper,
   runCommand,
   runtimeShell,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
   writeText,
   terraform-providers,
   installShellFiles,
@@ -19,7 +21,7 @@ let
     src = fetchFromGitHub {
       owner = "hashicorp";
       repo = "terraform";
-      rev = "v${version}";
+      tag = "v${version}";
       hash = "sha256-/eQWz7J+u7Jt49difHhKqgC60jfLKNFZq25SMKJ16sk=";
     };
 
@@ -45,17 +47,6 @@ let
       "-X 'github.com/hashicorp/terraform/version.dev=no'"
     ];
 
-    postPatch = ''
-      # Between go 1.23 and 1.24 the following GODEBUG setting was removed, and a new
-      # similar one was added.
-      # https://github.com/golang/go/issues/72111
-      # The setting is configured upstream due to the following timeouts caused by
-      # the TLS handshake using post-quantum crypto with servers that don't support it
-      # https://tldr.fail/
-      substituteInPlace go.mod \
-        --replace-quiet 'godebug tlskyber=0' 'godebug tlsmlkem=0'
-    '';
-
     nativeBuildInputs = [ installShellFiles ];
 
     postInstall = ''
@@ -63,10 +54,15 @@ let
       installShellCompletion --bash --name terraform <(echo complete -C terraform terraform)
     '';
 
-    preCheck = ''
-      export HOME=$TMPDIR
-      export TF_SKIP_REMOTE_TESTS=1
-    '';
+    __darwinAllowLocalNetworking = true;
+
+    nativeCheckInputs = [
+      writableTmpDirAsHomeHook
+      versionCheckHook
+    ];
+
+    doInstallCheck = true;
+    versionCheckProgramArg = "version";
 
     subPackages = [ "." ];
 
