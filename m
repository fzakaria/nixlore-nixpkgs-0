From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] warpgate: enable `__structuredAttrs`
Date: Sat, 21 Nov 2026 20:29:46 +0000
Message-ID: <591452.patch.71c8597e42f7@nixpkgs.nixlore.dev>
In-Reply-To: <591452@nixpkgs.nixlore.dev>
References: <591452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591452/commits/71c8597e42f782a8288290aee2283e0224c2cd6a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3159aa2b432c9166c326cd52991450377505c311)
---
 pkgs/by-name/wa/warpgate/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wa/warpgate/package.nix b/pkgs/by-name/wa/warpgate/package.nix
index efa6872cd91b..f063b1deb73e 100644
--- a/pkgs/by-name/wa/warpgate/package.nix
+++ b/pkgs/by-name/wa/warpgate/package.nix
@@ -28,6 +28,8 @@ rustPlatform.buildRustPackage (
 
       nativeBuildInputs = [ openapi-generator-cli ];
 
+      __structuredAttrs = true;
+
       preBuild = "rm node_modules/.bin/openapi-generator-cli";
 
       installPhase = ''
@@ -69,6 +71,8 @@ rustPlatform.buildRustPackage (
     ]
     ++ lib.optional withRDPLegacyTLSBackend "rdp-openssl-tls";
 
+    __structuredAttrs = true;
+
     preBuild = ''
       rm -rf .cargo/
       ln -rs "${webUi}" warpgate-web/dist
