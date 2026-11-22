From: "Dmitry Skibitsky" <dmitryskibitsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spotifast: skip a_child_dies_with_its_killed_parent test on darwin
Date: Sun, 22 Nov 2026 23:49:59 +0000
Message-ID: <591910.patch.020473727733@nixpkgs.nixlore.dev>
In-Reply-To: <591910@nixpkgs.nixlore.dev>
References: <591910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591910/commits/0204737277335ba27daf750b308a396439a63105
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test added in 0.17.2 checks that a child process dies with its killed
parent. In the Darwin sandbox the child outlives the parent, so the check
phase fails on aarch64-darwin. Skip it there, as is already done for the
orphan soloist test.

Assisted-by: Claude Sonnet 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/sp/spotifast/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
index 7ddcab345786..219851cbce73 100644
--- a/pkgs/by-name/sp/spotifast/package.nix
+++ b/pkgs/by-name/sp/spotifast/package.nix
@@ -82,6 +82,10 @@ rustPlatform.buildRustPackage rec {
   # Orphan soloist process never appears in the Nix sandbox; upstream CI runs it outside Nix.
   checkFlags = [
     "--skip=soloist::tests::reclaims_a_leftover_soloist_from_this_installation"
+  ]
+  # The child process outlives its killed parent in the Darwin sandbox.
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip=soloist::owned::tests::a_child_dies_with_its_killed_parent"
   ];
 
   buildInputs =
