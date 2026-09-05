From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfs: reduce test compilation resource usage
Date: Sat, 05 Sep 2026 02:07:33 +0000
Message-ID: <560081.patch.bee989149a80@nixpkgs.nixlore.dev>
In-Reply-To: <560081@nixpkgs.nixlore.dev>
References: <560081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560081/commits/bee989149a80188a963e093d800ea38b2251cda6
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (OpenAI Codex GPT-5.6-sol)
---
 pkgs/by-name/ru/rustfs/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
index 08d32088da93..ba3f11d9ae1c 100644
--- a/pkgs/by-name/ru/rustfs/package.nix
+++ b/pkgs/by-name/ru/rustfs/package.nix
@@ -91,6 +91,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Only build the main rustfs binary
   cargoBuildFlags = "-p rustfs";
 
+  # Restore Cargo's defaults for non-incremental release checks.
+  preCheck = ''
+    export CARGO_PROFILE_RELEASE_LTO=false
+    export CARGO_PROFILE_RELEASE_CODEGEN_UNITS=16
+  '';
+
   useNextest = true;
   cargoTestFlags = [
     "--package"
