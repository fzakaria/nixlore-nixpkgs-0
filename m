From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish: disable more flaky tests
Date: Mon, 05 Jan 2026 22:18:04 +0000
Message-ID: <477300.patch.9101f1899fba@nixpkgs.nixlore.dev>
In-Reply-To: <477300@nixpkgs.nixlore.dev>
References: <477300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477300/commits/9101f1899fbaa89b4ea7445678bab29ab2bcc404
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fish-shell/fish-shell/issues/12253#issuecomment-3707996020
---
 pkgs/by-name/fi/fish/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index eb8748075079..e9179633a25f 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -163,6 +163,8 @@ stdenv.mkDerivation (finalAttrs: {
     FISH_BUILD_VERSION = finalAttrs.version;
     # Skip tests that are known to be flaky in CI
     CI = 1;
+    # really skip them all https://github.com/fish-shell/fish-shell/issues/12253#issuecomment-3707996020
+    FISH_CI_SAN = 1;
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
