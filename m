From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvimpager: add writeableTmpDirAsHomeHook to allow log files in checks
Date: Fri, 09 Oct 2026 19:14:09 +0000
Message-ID: <572220.patch.d8d06f237db6@nixpkgs.nixlore.dev>
In-Reply-To: <572220@nixpkgs.nixlore.dev>
References: <572220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572220/commits/d8d06f237db68679e4f28cac6b1490a832c91d7b
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix nvim 0.12.6 compat

Co-Authored-By: Lucas Hoffman <lucc+nix@posteo.de>
---
 pkgs/by-name/nv/nvimpager/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nv/nvimpager/package.nix b/pkgs/by-name/nv/nvimpager/package.nix
index 433b71897ad0..a1dae709ab02 100644
--- a/pkgs/by-name/nv/nvimpager/package.nix
+++ b/pkgs/by-name/nv/nvimpager/package.nix
@@ -8,6 +8,7 @@
   procps,
   scdoc,
   util-linux,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,6 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
     neovim-unwrapped
     procps # for nvim_get_proc() which uses ps(1)
     util-linux
+    # Newer neovim versions seem to create the log file unconditionally so the
+    # test fail if it can not be written.
+    writableTmpDirAsHomeHook
   ];
   # filter out one test that fails in the sandbox of nix or with neovim v0.10
   # or on macOS
