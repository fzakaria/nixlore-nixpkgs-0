From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.buildRustPackage: enableParallelBuildingByDefault
Date: Mon, 15 Jun 2026 23:46:39 +0000
Message-ID: <532128.patch.6c0e94ee41df@nixpkgs.nixlore.dev>
In-Reply-To: <532128@nixpkgs.nixlore.dev>
References: <532128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532128/commits/6c0e94ee41df0df1c388eb3246a4cbd738af6a20
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-package/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index be511e775784..077a0ad94abb 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -175,6 +175,10 @@ lib.extendMkDerivation {
 
       strictDeps = true;
 
+      # cargo already builds in parallel, so let's set it explicitly
+      # to true to not change hashes when enableParallelBuildingByDefault is enabled
+      enableParallelBuilding = args.enableParallelBuilding or true;
+
       meta = meta // {
         badPlatforms = meta.badPlatforms or [ ] ++ rustc.badTargetPlatforms;
         # default to Rust's platforms
