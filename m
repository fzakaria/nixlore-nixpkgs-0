From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] warpgate: enable `__structuredAttrs`
Date: Sat, 21 Nov 2026 12:11:07 +0000
Message-ID: <591258.patch.3159aa2b432c@nixpkgs.nixlore.dev>
In-Reply-To: <591258@nixpkgs.nixlore.dev>
References: <591258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591258/commits/3159aa2b432c9166c326cd52991450377505c311
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warpgate/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wa/warpgate/package.nix b/pkgs/by-name/wa/warpgate/package.nix
index 80e8d33bb325..66c32513074b 100644
--- a/pkgs/by-name/wa/warpgate/package.nix
+++ b/pkgs/by-name/wa/warpgate/package.nix
@@ -33,6 +33,8 @@ rustPlatform.buildRustPackage (
 
       nativeBuildInputs = [ openapi-generator-cli ];
 
+      __structuredAttrs = true;
+
       preBuild = "rm node_modules/.bin/openapi-generator-cli";
 
       installPhase = ''
@@ -84,6 +86,8 @@ rustPlatform.buildRustPackage (
     ]
     ++ lib.optional withRDPLegacyTLSBackend "rdp-openssl-tls";
 
+    __structuredAttrs = true;
+
     preBuild = ''
       rm -rf .cargo/
       ln -rs "${webUi}" warpgate-web/dist
