From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] deno: more cleanly concat optional shell completion generation
Date: Fri, 25 Jul 2025 14:19:11 +0000
Message-ID: <428354.patch.cd9882f1779c@nixpkgs.nixlore.dev>
In-Reply-To: <428354@nixpkgs.nixlore.dev>
References: <428354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428354/commits/cd9882f1779cec3c0ed94e3527a7fdec755bc170
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deno/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index c3abdb168673..64ab1a5847d0 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -213,13 +213,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     # Remove non-essential binaries like denort and test_server
     find $out/bin/* -not -name "deno" -delete
-
-    ${lib.optionalString canExecute ''
-      installShellCompletion --cmd deno \
-        --bash <($out/bin/deno completions bash) \
-        --fish <($out/bin/deno completions fish) \
-        --zsh <($out/bin/deno completions zsh)
-    ''}
+  ''
+  + lib.optionalString canExecute ''
+    installShellCompletion --cmd deno \
+      --bash <($out/bin/deno completions bash) \
+      --fish <($out/bin/deno completions fish) \
+      --zsh <($out/bin/deno completions zsh)
   '';
 
   doInstallCheck = canExecute;
