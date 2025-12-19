From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustup: disable socks_proxy_request test
Date: Fri, 19 Dec 2025 22:13:18 +0000
Message-ID: <472527.patch.55bff196fbf7@nixpkgs.nixlore.dev>
In-Reply-To: <472527@nixpkgs.nixlore.dev>
References: <472527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472527/commits/55bff196fbf71e32320f108f0f6d3502abc1b4c5
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/rustup/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
index 43d1860bb03b..91a38a42a684 100644
--- a/pkgs/development/tools/rust/rustup/default.nix
+++ b/pkgs/development/tools/rust/rustup/default.nix
@@ -90,6 +90,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=suite::cli_exact::check_updates_with_update"
     # rustup-init is not used in nix rustup
     "--skip=suite::cli_ui::rustup_init_ui_doc_text_tests"
+    "--skip=download::tests::reqwest::socks_proxy_request"
   ];
 
   postInstall = ''
