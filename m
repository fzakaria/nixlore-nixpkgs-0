From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zipline: prune node_modules
Date: Fri, 08 Aug 2025 15:04:57 +0000
Message-ID: <432028.patch.bedeb5bb275a@nixpkgs.nixlore.dev>
In-Reply-To: <432028@nixpkgs.nixlore.dev>
References: <432028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432028/commits/bedeb5bb275a9de61c26db998f33630f7c56556e
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces the closure size from 3.7 GiB to 2.4 GiB.
---
 pkgs/by-name/zi/zipline/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
index dbc471813148..cd8d868bc2a5 100644
--- a/pkgs/by-name/zi/zipline/package.nix
+++ b/pkgs/by-name/zi/zipline/package.nix
@@ -85,6 +85,9 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    pnpm prune --prod
+    find node_modules -xtype l -delete
+
     mkdir -p $out/{bin,share/zipline}
 
     cp -r build generated node_modules prisma .next mimes.json code.json package.json $out/share/zipline
