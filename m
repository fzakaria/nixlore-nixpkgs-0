From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <p@hurlimann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neovim/tests: add tests for wrapping with python3, perl, ruby and nodejs providers
Date: Wed, 17 Jun 2026 17:29:37 +0000
Message-ID: <532737.patch.b59d3e6af94b@nixpkgs.nixlore.dev>
In-Reply-To: <532737@nixpkgs.nixlore.dev>
References: <532737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532737/commits/b59d3e6af94b3acfdbdbb4735024ca017dd55956
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/tests/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
index d867a4d87985..89e52832d414 100644
--- a/pkgs/applications/editors/neovim/tests/default.nix
+++ b/pkgs/applications/editors/neovim/tests/default.nix
@@ -168,6 +168,13 @@ pkgs.lib.recurseIntoAttrs rec {
       "${./init-single-lines.vim}"
   '';
 
+  nvim_with_providers = neovim.override {
+    withPython3 = true;
+    withRuby = true;
+    withNodeJs = true;
+    withPerl = true;
+  };
+
   nvim_via_override = neovim.override {
     extraName = "-via-override";
     configure = {
