From: "Erin van der Veen" <erin.vanderveen@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: fix webUISupport build
Date: Tue, 16 Jun 2026 13:52:49 +0000
Message-ID: <532332.patch.dc10ad042bed@nixpkgs.nixlore.dev>
In-Reply-To: <532332@nixpkgs.nixlore.dev>
References: <532332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532332/commits/dc10ad042bed60a3a5fae27a37f14a1f2ee78570
X-GitHub-Login: ErinvanderVeen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
index 1ae410255fc0..aa843a73ed70 100644
--- a/pkgs/by-name/tr/tree-sitter/package.nix
+++ b/pkgs/by-name/tr/tree-sitter/package.nix
@@ -152,7 +152,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postPatch =
     lib.optionalString webUISupport ''
-      substituteInPlace cli/loader/src/lib.rs \
+      substituteInPlace crates/xtask/src/build_wasm.rs \
           --replace-fail 'let emcc_name = if cfg!(windows) { "emcc.bat" } else { "emcc" };' 'let emcc_name = "${lib.getExe' emscripten "emcc"}";'
     ''
     # when building on static platforms:
