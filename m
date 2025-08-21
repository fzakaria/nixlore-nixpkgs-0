From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] envoy: add git dependency
Date: Thu, 21 Aug 2025 18:30:39 +0000
Message-ID: <435633.patch.6c9595844f2b@nixpkgs.nixlore.dev>
In-Reply-To: <435633@nixpkgs.nixlore.dev>
References: <435633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435633/commits/6c9595844f2bb6aec59752644abc03a5aa62ca88
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some crates depended on by wasmtime are referenced directly from Git, so
we'll need a git binary available.

Part of fixing #425065.
---
 pkgs/by-name/en/envoy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
index 88e6f9706fb3..c8d1fce18a41 100644
--- a/pkgs/by-name/en/envoy/package.nix
+++ b/pkgs/by-name/en/envoy/package.nix
@@ -23,6 +23,7 @@
   gnutar,
   gnugrep,
   envoy,
+  git,
 
   # v8 (upstream default), wavm, wamr, wasmtime, disabled
   wasmRuntime ? "wamr",
@@ -120,6 +121,7 @@ buildBazelPackage rec {
     ninja
     patchelf
     cacert
+    git
   ];
 
   buildInputs = [ linuxHeaders ];
