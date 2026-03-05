From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devenv: move env flags and split flags for structuredAttrs
Date: Thu, 05 Mar 2026 09:44:34 +0000
Message-ID: <496831.patch.bfbafcea4cf1@nixpkgs.nixlore.dev>
In-Reply-To: <496831@nixpkgs.nixlore.dev>
References: <496831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496831/commits/bfbafcea4cf19174d311e1ea39f488cbe270cb70
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devenv/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index 78393d8182fb..a899402de21c 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -53,11 +53,18 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-dzho5gZmfji4n+zHwr2uCqOijCFpVj9loYr8VQNil3g=";
 
-  RUSTFLAGS = "--cfg tracing_unstable";
-  LIBSQLITE3_SYS_USE_PKG_CONFIG = "1";
-  VERGEN_IDEMPOTENT = "1";
+  env = {
+    RUSTFLAGS = "--cfg tracing_unstable";
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = "1";
+    VERGEN_IDEMPOTENT = "1";
+  };
 
-  cargoBuildFlags = [ "-p devenv -p devenv-run-tests" ];
+  cargoBuildFlags = [
+    "-p"
+    "devenv"
+    "-p"
+    "devenv-run-tests"
+  ];
 
   nativeBuildInputs = [
     installShellFiles
