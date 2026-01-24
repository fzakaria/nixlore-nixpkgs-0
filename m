From: "iko" <mail@iko.soy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parseable: 2.5.1 -> 2.5.10
Date: Sat, 24 Jan 2026 02:46:42 +0000
Message-ID: <483250.patch.518c7e80aba3@nixpkgs.nixlore.dev>
In-Reply-To: <483250@nixpkgs.nixlore.dev>
References: <483250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483250/commits/518c7e80aba3df5dce5ac12308cf15f01a661b6b
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parseable/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/parseable/package.nix b/pkgs/by-name/pa/parseable/package.nix
index 3ab66f0be613..a8588653b29a 100644
--- a/pkgs/by-name/pa/parseable/package.nix
+++ b/pkgs/by-name/pa/parseable/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rdkafka,
   pkg-config,
   fetchFromGitHub,
@@ -11,21 +12,21 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "parseable";
-  version = "2.5.1";
+  version = "2.5.10";
 
   src = fetchFromGitHub {
     owner = "parseablehq";
     repo = "parseable";
     tag = "v${version}";
-    hash = "sha256-+KTSpkrMlIu24YvHvLOLHZiqRZua3D7/kprFqtRuNOQ=";
+    hash = "sha256-Asb6064TqvL9kNkWBMj4Z+1j1yIM+iBWsN+R5EuMOVA=";
   };
 
   LOCAL_ASSETS_PATH = fetchzip {
     url = "https://parseable-prism-build.s3.us-east-2.amazonaws.com/v${version}/build.zip";
-    hash = "sha256-tSH9gyB9T2ywut+joLIp55Us2ALKvgsyiG/gBQgYLfI=";
+    hash = "sha256-gWzfucetsJJSSjI9nGm7I8xLo0t1VKb4AertiEGuLWA=";
   };
 
-  cargoHash = "sha256-3hMGiQmXxar4n4cGPrj4UUznNi8V5YokH+29UGmz34Y=";
+  cargoHash = "sha256-1K+EY8YkAjLiWfqUkgkqQOveXjHzraEV51zz3gwGMNs=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -36,6 +37,11 @@ rustPlatform.buildRustPackage rec {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  # Disables tests that rely on hostnames.
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip=generate_correct_path_with_current_time_and"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
