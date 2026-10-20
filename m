From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bundix: write the gemspec licenses to gemset.nix
Date: Tue, 20 Oct 2026 20:47:52 +0000
Message-ID: <576545.patch.4096b2b0eb0b@nixpkgs.nixlore.dev>
In-Reply-To: <576545@nixpkgs.nixlore.dev>
References: <576545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576545/commits/4096b2b0eb0b7735b8d886b34f4b2ee15881b8eb
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch, bundix writes the `licenses` of each gem from a remote to `gemset.nix`, and `buildRubyGem` can set `meta.license` from them. The patch is from an open PR, because the bundix repository has not merged a change since 2023.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_017suXJrdCohj4k1zNZaRkEg
---
 pkgs/by-name/bu/bundix/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/bu/bundix/package.nix b/pkgs/by-name/bu/bundix/package.nix
index f313b40e899c..ef2061ea7108 100644
--- a/pkgs/by-name/bu/bundix/package.nix
+++ b/pkgs/by-name/bu/bundix/package.nix
@@ -1,6 +1,7 @@
 {
   buildRubyGem,
   fetchFromGitHub,
+  fetchpatch,
   makeWrapper,
   lib,
   bundler,
@@ -22,6 +23,15 @@ buildRubyGem rec {
     hash = "sha256-QnNdseCSwQYhO/ybzWsflMEk68TMgPU3HqXJ7av3SHE=";
   };
 
+  patches = [
+    # Write the licenses of the gemspec to gemset.nix.
+    # https://github.com/nix-community/bundix/pull/124
+    (fetchpatch {
+      url = "https://github.com/nix-community/bundix/commit/0c53f0f192c2646a9e45bc5a819f570aa9bd16fe.patch";
+      hash = "sha256-dXIIEWh319ty5NNpNXu+PXRUOipFOHzMcR3xXIuknHY=";
+    })
+  ];
+
   buildInputs = [
     ruby
     bundler
