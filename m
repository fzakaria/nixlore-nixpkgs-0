From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] just: install the provided agent skill
Date: Mon, 19 Oct 2026 09:29:50 +0000
Message-ID: <575896.patch.47bbca1faa8b@nixpkgs.nixlore.dev>
In-Reply-To: <575896@nixpkgs.nixlore.dev>
References: <575896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575896/commits/47bbca1faa8b120649b5ed55d284cf9ef08fade2
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/just/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ju/just/package.nix b/pkgs/by-name/ju/just/package.nix
index 1cf17a6dcbcb..8052c6688ce2 100644
--- a/pkgs/by-name/ju/just/package.nix
+++ b/pkgs/by-name/ju/just/package.nix
@@ -5,6 +5,7 @@
   rustPlatform,
   bashInteractive,
   coreutils,
+  installAgentSkills,
   installShellFiles,
   libiconv,
   mdbook,
@@ -41,9 +42,11 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-zpP5XLmgQFH4+B97zMhh+iE6kS+PHTh9heH89rXCQo0=";
 
-  nativeBuildInputs =
-    lib.optionals (installShellCompletions || installManPages) [ installShellFiles ]
-    ++ lib.optionals withDocumentation [ mdbook ];
+  nativeBuildInputs = [
+    installAgentSkills
+  ]
+  ++ lib.optionals (installShellCompletions || installManPages) [ installShellFiles ]
+  ++ lib.optionals withDocumentation [ mdbook ];
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
   preCheck = ''
