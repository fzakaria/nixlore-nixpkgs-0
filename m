From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: fix darwin build
Date: Sun, 31 May 2026 00:06:48 +0000
Message-ID: <526166.patch.fa68abab8a43@nixpkgs.nixlore.dev>
In-Reply-To: <526166@nixpkgs.nixlore.dev>
References: <526166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526166/commits/fa68abab8a43549d3eb8972388277ed5b8a79081
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mise/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 21984c27b8d5..a3a2d9f7f06f 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -86,6 +86,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # some tests access the same folders, don't test in parallel to avoid race conditions
   dontUseCargoParallelTests = true;
 
+  # HTTP tests use mock servers that bind to localhost. Without this, darwin builds fail.
+  __darwinAllowLocalNetworking = true;
+
   postInstall = ''
     installManPage ./man/man1/mise.1
 
