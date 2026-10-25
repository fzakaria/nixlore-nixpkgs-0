From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] defmt-print: use versionCheckHook
Date: Sun, 25 Oct 2026 09:13:12 +0000
Message-ID: <578695.patch.0fe6353a8989@nixpkgs.nixlore.dev>
In-Reply-To: <578695@nixpkgs.nixlore.dev>
References: <578695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578695/commits/0fe6353a898939d6df2ea0b9bd1e8869cd83eb79
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defmt-print/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/de/defmt-print/package.nix b/pkgs/by-name/de/defmt-print/package.nix
index 30e63d624a7a..370acff21e05 100644
--- a/pkgs/by-name/de/defmt-print/package.nix
+++ b/pkgs/by-name/de/defmt-print/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   rustPlatform,
   nix-update-script,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -23,6 +24,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "defmt-print"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   # Fails with
   #
   # error: to run unit tests enable the `unstable-test` feature, e.g. `cargo t --features unstable-test`
