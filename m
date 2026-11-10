From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] bat: fix tests with rust 1.100
Date: Tue, 10 Nov 2026 13:31:52 +0000
Message-ID: <586088.patch.7c51ddd71e1f@nixpkgs.nixlore.dev>
In-Reply-To: <586088@nixpkgs.nixlore.dev>
References: <586088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586088/commits/7c51ddd71e1f676d98baaa6f39742a657a61dd6e
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bat/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/bat/package.nix b/pkgs/by-name/ba/bat/package.nix
index e2b4028989f0..99a360b0e480 100644
--- a/pkgs/by-name/ba/bat/package.nix
+++ b/pkgs/by-name/ba/bat/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   less,
   installShellFiles,
@@ -25,7 +26,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-IbTvFT37BFo0tKOiApDL9sT+/nMD33MO3TXuho+lF2c=";
   };
 
-  cargoHash = "sha256-WRLCs1hrwFT3tya9CzKUuh5g+6fYqKDtv3yvDx8Wws8=";
+  cargoPatches = [
+    # cargo 1.100 changed the way the target directory is structured. bat's
+    # tests assumed the old layout, so pull the patch which respects
+    # `CARGO_BIN_EXE_bat`.
+    (fetchpatch {
+      name = "replace-deprecated-cargo_bin-with-cargo_bin-macro.patch";
+      url = "https://github.com/sharkdp/bat/commit/6c75acfffcf63ca8df7a3e4b2808f64ceb13cdf2.patch";
+      hash = "sha256-G7I6scEuoUztBORne6arRDUCDkqq2gmTG09pcnhD1Rk=";
+    })
+  ];
+
+  cargoHash = "sha256-o0r8iCta5JrTbqlNR4SlNKySsgnahzKbLHGRjSdKL+g=";
 
   env.LIBGIT2_NO_VENDOR = 1;
 
