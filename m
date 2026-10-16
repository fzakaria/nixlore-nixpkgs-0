From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-pgrx: fix forced system libraries
Date: Fri, 16 Oct 2026 00:20:09 +0000
Message-ID: <574648.patch.012fd5bebfbe@nixpkgs.nixlore.dev>
In-Reply-To: <574648@nixpkgs.nixlore.dev>
References: <574648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574648/commits/012fd5bebfbeaced7d3ffaa072a0ec99d2fd8f13
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-pgrx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix
index b6ddcf7c054c..15b18c95f577 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/default.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/default.nix
@@ -2,6 +2,7 @@
   fetchCrate,
   lib,
   openssl,
+  zstd,
   pkg-config,
   rustPlatform,
 }:
@@ -33,6 +34,7 @@ let
 
       buildInputs = [
         openssl
+        zstd
       ];
 
       preCheck = ''
