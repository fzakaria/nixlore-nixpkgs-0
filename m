From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nushellPlugins.highlight: 1.4.8+0.106.0 -> 1.4.9+0.107.0
Date: Thu, 16 Oct 2025 10:00:58 +0000
Message-ID: <452535.patch.0f396bc7f3c3@nixpkgs.nixlore.dev>
In-Reply-To: <452535@nixpkgs.nixlore.dev>
References: <452535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452535/commits/0f396bc7f3c32cb225e08907eacf21b7d3280355
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/highlight.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/shells/nushell/plugins/highlight.nix b/pkgs/shells/nushell/plugins/highlight.nix
index 33aaea83ec75..ba3c612a0bb5 100644
--- a/pkgs/shells/nushell/plugins/highlight.nix
+++ b/pkgs/shells/nushell/plugins/highlight.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_highlight";
-  version = "1.4.8+0.106.0";
+  version = "1.4.9+0.107.0";
 
   src = fetchFromGitHub {
     owner = "cptpiepmatz";
     repo = "nu-plugin-highlight";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H7bCX13miQECEPCOT2eF+TBkUU3qff+LhOiA008GLdI=";
+    hash = "sha256-y+IGbgQ2DOHMKlImqvt819aeXrQ5td00rjHFimzrOz8=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-Qf6qEY6imcI0rfktGl5ErsbT+HCDgTohl+NKFsrQbzA=";
+  cargoHash = "sha256-vTxDgdwoKRM4AIMqQPWKqYsO7tvdeHpunq6nsctoblg=";
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
 
@@ -33,7 +33,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "nu_plugin_highlight";
     homepage = "https://github.com/cptpiepmatz/nu-plugin-highlight";
     license = lib.licenses.mit;
-    broken = true;
-    maintainers = with lib.maintainers; [ aciceri mgttlinger ];
+    maintainers = with lib.maintainers; [
+      aciceri
+      mgttlinger
+    ];
   };
 })
