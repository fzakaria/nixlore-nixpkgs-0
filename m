From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pomsky: add nix-update-script
Date: Mon, 18 May 2026 11:12:39 +0000
Message-ID: <521540.patch.317f6166f4e2@nixpkgs.nixlore.dev>
In-Reply-To: <521540@nixpkgs.nixlore.dev>
References: <521540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521540/commits/317f6166f4e21d8922da883ed7624ffb08596ca7
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pomsky/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/pomsky/package.nix b/pkgs/by-name/po/pomsky/package.nix
index 930f2aaed671..ba55025ba4a5 100644
--- a/pkgs/by-name/po/pomsky/package.nix
+++ b/pkgs/by-name/po/pomsky/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   pkg-config,
   oniguruma,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -32,9 +34,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     RUSTONIG_SYSTEM_LIBONIG = true;
   };
 
-  # thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: invalid option '--test-threads''
+  # Compatibility tests run against different regex implementations.
+  # Some can be run by providing `jdk*_headless` and `python3` `nativeCheckInputs`,
+  # while some cannot, i.e. `deno`-based requires network access and `dotnet-script` is not packaged,
+  # and they cannot be disabled partially.
   doCheck = false;
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Portable, modern regular expression language";
     mainProgram = "pomsky";
