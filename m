From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mdbook: fix tests with rust 1.100
Date: Tue, 10 Nov 2026 13:31:51 +0000
Message-ID: <586088.patch.726c834311d6@nixpkgs.nixlore.dev>
In-Reply-To: <586088@nixpkgs.nixlore.dev>
References: <586088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586088/commits/726c834311d6901e43068713e94ee6d619210696
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/md/mdbook/package.nix b/pkgs/by-name/md/mdbook/package.nix
index e421f8803341..5ca50147178c 100644
--- a/pkgs/by-name/md/mdbook/package.nix
+++ b/pkgs/by-name/md/mdbook/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
+  fetchpatch,
   nix,
   rustPlatform,
   installShellFiles,
@@ -25,6 +25,15 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-OmlcPZuQ1RbyFrF5tuztucgtCA544UHJxEaXh/mfSHQ=";
 
+  patches = [
+    # fix tests which assert on output when compiling with rust 1.100
+    (fetchpatch {
+      name = "rust-1.100-cargo-clippy-lints.patch";
+      url = "https://github.com/rust-lang/mdBook/commit/7a8d704ab8b82fdc28c8d0bd97aa814c58b5d985.patch";
+      hash = "sha256-od6TIOEUrEECGlPldbck1sriU17TjgPwlZJ1ZRukc8c=";
+    })
+  ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
