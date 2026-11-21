From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stoolap: fix build
Date: Sat, 21 Nov 2026 10:22:29 +0000
Message-ID: <591232.patch.67683ca8f298@nixpkgs.nixlore.dev>
In-Reply-To: <591232@nixpkgs.nixlore.dev>
References: <591232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591232/commits/67683ca8f2984f241dcac84e8addea3fe7858407
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/st/stoolap/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/stoolap/package.nix b/pkgs/by-name/st/stoolap/package.nix
index 79c8ad5b3ccc..bc60b427f6d1 100644
--- a/pkgs/by-name/st/stoolap/package.nix
+++ b/pkgs/by-name/st/stoolap/package.nix
@@ -18,6 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-ZZa+F0yQKBNkxZgPsMi6imjfojn2oUIrGKmMfjY4tD8=";
 
+  # `panic = "abort"` in the release profile makes the tests rebuild the lib
+  # with unwind into the same files: https://github.com/rust-lang/cargo/issues/6313
+  checkType = "debug";
+
   # On aarch64-darwin, dev target needs to set panic strategy to abort
   # However this must be set while the flag `-Zpanic_abort_tests` is also set,
   # which could only be done in Rust nightly toolchain.
