From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ownserver: enable darwinAllowLocalNetworking for tests
Date: Wed, 06 May 2026 08:04:36 +0000
Message-ID: <517215.patch.2f5a2a048ef8@nixpkgs.nixlore.dev>
In-Reply-To: <517215@nixpkgs.nixlore.dev>
References: <517215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517215/commits/2f5a2a048ef82de36e7cd7b44cc92fa31811dccb
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/ownserver/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ow/ownserver/package.nix b/pkgs/by-name/ow/ownserver/package.nix
index 38a810e133bc..4ee452b05dd2 100644
--- a/pkgs/by-name/ow/ownserver/package.nix
+++ b/pkgs/by-name/ow/ownserver/package.nix
@@ -33,6 +33,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
+  # `proxy_client::fetch_token_test` spins up a warp server during `cargo test`.
+  __darwinAllowLocalNetworking = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
