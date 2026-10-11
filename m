From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rust-analyzer-unwrapped: fix and re-enable nvim lsp test
Date: Sun, 11 Oct 2026 17:17:53 +0000
Message-ID: <572893.patch.5f8814260afa@nixpkgs.nixlore.dev>
In-Reply-To: <572893@nixpkgs.nixlore.dev>
References: <572893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572893/commits/5f8814260afa02a32e2188961a272397fdd6e4b5
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ru/rust-analyzer-unwrapped/package.nix    |  5 ++-
 .../test-neovim-lsp.nix                       | 34 +++++++++++++------
 2 files changed, 25 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
index fbf780d664c5..b81cc121cc58 100644
--- a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
+++ b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  callPackage,
   fetchFromGitHub,
   rustPlatform,
   cmake,
@@ -64,9 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru = {
     updateScript = nix-update-script { };
     # FIXME: Pass overridden `rust-analyzer` once `buildRustPackage` also implements #119942
-    # FIXME: test script can't find rust std lib so hover doesn't return expected result
-    # https://github.com/NixOS/nixpkgs/pull/354304
-    # tests.neovim-lsp = callPackage ./test-neovim-lsp.nix { };
+    tests.neovim-lsp = callPackage ./test-neovim-lsp.nix { };
   };
 
   meta = {
diff --git a/pkgs/by-name/ru/rust-analyzer-unwrapped/test-neovim-lsp.nix b/pkgs/by-name/ru/rust-analyzer-unwrapped/test-neovim-lsp.nix
index 9e7219763b89..ef58f4469e33 100644
--- a/pkgs/by-name/ru/rust-analyzer-unwrapped/test-neovim-lsp.nix
+++ b/pkgs/by-name/ru/rust-analyzer-unwrapped/test-neovim-lsp.nix
@@ -14,7 +14,7 @@ runCommand "test-neovim-rust-analyzer"
       rustc
     ];
 
-    testRustSrc = ''
+    testRustSrc = /* rust */ ''
       fn main() {
         let mut var = vec![None];
         var.push(Some("hello".to_owned()));
@@ -24,10 +24,29 @@ runCommand "test-neovim-rust-analyzer"
     # NB. Wait for server done type calculations before sending `hover` request,
     # otherwise it would return `{unknown}`.
     # Ref: https://github.com/rust-lang/rust-analyzer/blob/7b11fdeb681c12002861b9804a388efde81c9647/docs/dev/lsp-extensions.md#server-status
-    nvimConfig = ''
+    nvimConfig = /* lua */ ''
+      function test_hover ()
+        -- trigger hover request manually
+        -- cannot use `vim.lsp.buf.hover()` since nvim 0.11 removed client-to-server handlers
+        vim.lsp.buf_request_all(
+          vim.api.nvim_get_current_buf(),
+          "textDocument/hover",
+          vim.lsp.util.make_position_params(0, 'utf-8'),
+          function(results)
+            for client_id, response in pairs(results) do
+              if response.result then
+                -- Keep newlines.
+                io.write(response.result.contents.value)
+              end
+            end
+            vim.cmd("q")
+          end
+        )
+      end
+
       local caps = vim.lsp.protocol.make_client_capabilities()
       caps["experimental"] = { serverStatusNotification = true }
-      vim.lsp.buf_attach_client(vim.api.nvim_get_current_buf(), vim.lsp.start_client({
+      vim.lsp.buf_attach_client(vim.api.nvim_get_current_buf(), vim.lsp.start({
         cmd = { "rust-analyzer" },
         capabilities = caps,
         handlers = {
@@ -35,20 +54,13 @@ runCommand "test-neovim-rust-analyzer"
             if msg.health == "ok" then
               if msg.quiescent then
                 vim.cmd("goto 23") -- let mut |var =...
-                vim.lsp.buf.hover()
+                test_hover()
               end
             else
               print("error: server status is not ok: ")
               vim.cmd("q")
             end
           end,
-          ["textDocument/hover"] = function(_, msg, ctx)
-            if msg then
-              -- Keep newlines.
-              io.write(msg.contents.value)
-              vim.cmd("q")
-            end
-          end,
         },
         on_error = function(code)
           print("error: " .. code)
