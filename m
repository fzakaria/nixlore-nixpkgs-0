From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] vimPlugins.avante-nvim: add native library dependencies
Date: Tue, 10 Nov 2026 21:58:17 +0000
Message-ID: <586430.patch.e9520880639a@nixpkgs.nixlore.dev>
In-Reply-To: <586430@nixpkgs.nixlore.dev>
References: <586430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586430/commits/e9520880639a78421321443d7ab2430e954fbec6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use system aws-lc and oniguruma for the Rust library build.
---
 .../editors/vim/plugins/non-generated/avante-nvim/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
index dea890636cd4..fe4df95fd17c 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  aws-lc,
   fetchFromGitHub,
   nix-update-script,
+  oniguruma,
   openssl,
   pkg-config,
   rustPlatform,
@@ -32,6 +34,8 @@ let
     ];
 
     buildInputs = [
+      aws-lc
+      oniguruma
       openssl
     ];
 
