From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/43] hindsight-cli: fix update script
Date: Thu, 26 Nov 2026 08:14:56 +0000
Message-ID: <593487.patch.a3e5554465b0@nixpkgs.nixlore.dev>
In-Reply-To: <593487@nixpkgs.nixlore.dev>
References: <593487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593487/commits/a3e5554465b04a77de853f72f8517693f1921191
X-GitHub-Login: MashyBasker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Desktop, claude-opus-5-5
---
 pkgs/by-name/hi/hindsight-cli/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hindsight-cli/package.nix b/pkgs/by-name/hi/hindsight-cli/package.nix
index 562ecc4fa981..a3783aea8189 100644
--- a/pkgs/by-name/hi/hindsight-cli/package.nix
+++ b/pkgs/by-name/hi/hindsight-cli/package.nix
@@ -21,13 +21,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-fykytEgE0dapJhDtky4zyWwXgBgiuvufPkfdbnssi8g=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/hindsight-cli";
+  cargoRoot = "hindsight-cli";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
 
   # Upstream does not commit a Cargo.lock for the CLI.
   cargoLock.lockFile = ./Cargo.lock;
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${./Cargo.lock} hindsight-cli/Cargo.lock
   '';
 
   nativeBuildInputs = [ pkg-config ];
