From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu-mcp-server: prune deps before installing
Date: Fri, 23 Oct 2026 03:21:39 +0000
Message-ID: <577641.patch.5d425217bfa6@nixpkgs.nixlore.dev>
In-Reply-To: <577641@nixpkgs.nixlore.dev>
References: <577641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577641/commits/5d425217bfa6c2ca02b033f22a8e16ffd1aa70cf
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~285mb of install size
---
 pkgs/by-name/op/opentofu-mcp-server/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/op/opentofu-mcp-server/package.nix b/pkgs/by-name/op/opentofu-mcp-server/package.nix
index 471e4bfa8ab6..c84ec1ef2e0b 100644
--- a/pkgs/by-name/op/opentofu-mcp-server/package.nix
+++ b/pkgs/by-name/op/opentofu-mcp-server/package.nix
@@ -44,6 +44,13 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  preInstall = ''
+    CI=true pnpm prune --prod --ignore-scripts
+    # Clean up broken symlinks left behind by `pnpm prune`
+    # https://github.com/pnpm/pnpm/issues/3645
+    find node_modules -xtype l -delete
+  '';
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/lib/opentofu-mcp-server
