From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-arc: fix darwin build
Date: Fri, 07 Aug 2026 23:49:26 +0000
Message-ID: <550346.patch.0deabb40175c@nixpkgs.nixlore.dev>
In-Reply-To: <550346@nixpkgs.nixlore.dev>
References: <550346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550346/commits/0deabb40175c5165f29e6fe02fabcc6bfa6c3847
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-arc/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-arc/package.nix b/pkgs/by-name/ca/cargo-arc/package.nix
index c4b3efa70da3..64152e835437 100644
--- a/pkgs/by-name/ca/cargo-arc/package.nix
+++ b/pkgs/by-name/ca/cargo-arc/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
@@ -24,6 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Tries to read from dir $CARGO_MANIFEST_DIR
     "--skip=test_analyze_empty_history"
     "--skip=test_analyze_real_repo"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Tries to read /proc/1/mem
+    "--skip=test_load_io_error"
   ];
 
   passthru.updateScript = nix-update-script { };
