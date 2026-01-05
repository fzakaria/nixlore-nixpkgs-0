From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish: disable more flaky tests
Date: Mon, 05 Jan 2026 22:40:42 +0000
Message-ID: <477304.patch.21454e93adfa@nixpkgs.nixlore.dev>
In-Reply-To: <477304@nixpkgs.nixlore.dev>
References: <477304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477304/commits/21454e93adfa3e5dbb3b4921948f00438c83a26c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fish-shell/fish-shell/issues/12253#issuecomment-3707996020
(cherry picked from commit 9101f1899fbaa89b4ea7445678bab29ab2bcc404)
---
 pkgs/by-name/fi/fish/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 61d3dbcd4295..1f08b208ff60 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -164,6 +164,8 @@ stdenv.mkDerivation (finalAttrs: {
     FISH_BUILD_VERSION = finalAttrs.version;
     # Skip tests that are known to be flaky in CI
     CI = 1;
+    # really skip them all https://github.com/fish-shell/fish-shell/issues/12253#issuecomment-3707996020
+    FISH_CI_SAN = 1;
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
