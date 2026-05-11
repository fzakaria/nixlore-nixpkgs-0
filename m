From: "Josef Hofer" <me@jhofer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tidal: dont strip
Date: Mon, 11 May 2026 17:07:48 +0000
Message-ID: <519076.patch.a1954e76ee72@nixpkgs.nixlore.dev>
In-Reply-To: <519076@nixpkgs.nixlore.dev>
References: <519076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519076/commits/a1954e76ee72393abda658c5b9cd3dd371e22b6c
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The TIDAL.app bundle is a signed Electron app, stripping invalidates
code signatures and crashes newer cctools llvm-strip on
_CodeSignature/CodeResources.
---
 pkgs/by-name/ti/tidal/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ti/tidal/package.nix b/pkgs/by-name/ti/tidal/package.nix
index 2ada01e637fe..8c511ca6f456 100644
--- a/pkgs/by-name/ti/tidal/package.nix
+++ b/pkgs/by-name/ti/tidal/package.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation {
   strictDeps = true;
   __structuredAttrs = true;
 
+  dontStrip = true;
+
   installPhase = ''
     runHook preInstall
 
