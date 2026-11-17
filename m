From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cc-switch: allow local networking in darwin tests
Date: Tue, 17 Nov 2026 18:48:37 +0000
Message-ID: <589608.patch.054984025e4b@nixpkgs.nixlore.dev>
In-Reply-To: <589608@nixpkgs.nixlore.dev>
References: <589608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589608/commits/054984025e4bfcfdecd03b972ac9f6bae6265e8e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/cc/cc-switch/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
index 493da3df3057..a5b69997885b 100644
--- a/pkgs/by-name/cc/cc-switch/package.nix
+++ b/pkgs/by-name/cc/cc-switch/package.nix
@@ -110,10 +110,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # the previous cargo-only packaging already shipped this combination.
   tauriBuildFlags = [ "--ignore-version-mismatches" ];
 
-  # Proxy startup test binds to a local address, which the darwin sandbox blocks.
-  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "--skip=services::provider::tests::update_current_claude_provider_syncs_live_when_proxy_takeover_detected_without_backup"
-  ];
+  # Proxy tests bind to local addresses
+  __darwinAllowLocalNetworking = true;
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p "$out/bin"
