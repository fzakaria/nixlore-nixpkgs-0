From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-atlas-cli: 1.59.1 -> 1.60.1
Date: Thu, 19 Nov 2026 23:12:47 +0000
Message-ID: <590655.patch.42e83e2e0d65@nixpkgs.nixlore.dev>
In-Reply-To: <590655@nixpkgs.nixlore.dev>
References: <590655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590655/commits/42e83e2e0d65fe5eb77bf191c9c7362dde01460e
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT 6.2 Sol)
---
 pkgs/by-name/mo/mongodb-atlas-cli/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-atlas-cli/package.nix b/pkgs/by-name/mo/mongodb-atlas-cli/package.nix
index d815c5e0b2ee..03af443f79ad 100644
--- a/pkgs/by-name/mo/mongodb-atlas-cli/package.nix
+++ b/pkgs/by-name/mo/mongodb-atlas-cli/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "mongodb-atlas-cli";
-  version = "1.59.1";
+  version = "1.60.1";
 
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = "mongodb-atlas-cli";
-    tag = "atlascli/v${finalAttrs.version}";
-    hash = "sha256-q7bXQWkpOLZxDCzYTd71YAvi4F1OrPi0M/Wz0Rr1Uq0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lZxZODgkjcPrtI0HnO5JDsVPDqSPIsi4oqWXO6jbvyM=";
   };
 
-  vendorHash = "sha256-Vzx0uwKLpn0nXIHDrftNs2hu4FkpjmvdfUHriaShJaQ=";
+  vendorHash = "sha256-Z52ECOdbTmnyvahaAPJundd2eJy6hIfWxaTgfIl9tMc=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -34,16 +34,13 @@ buildGoModule (finalAttrs: {
   subPackages = [ "cmd/atlas" ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd atlas \
-      --bash <($out/bin/atlas completion bash) \
-      --fish <($out/bin/atlas completion fish) \
-      --zsh <($out/bin/atlas completion zsh)
+    for shell in bash fish zsh; do
+      installShellCompletion --cmd atlas "--$shell" <("$out/bin/atlas" completion "$shell")
+    done
   '';
 
   passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [ "--version-regex=atlascli/v(.+)" ];
-    };
+    updateScript = nix-update-script { };
     tests.version = testers.testVersion {
       package = mongodb-atlas-cli;
       version = "v${finalAttrs.version}";
