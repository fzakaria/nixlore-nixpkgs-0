From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop: avoid duplicating element-web
Date: Fri, 25 Sep 2026 14:23:33 +0000
Message-ID: <566867.patch.8a66a0b8fb36@nixpkgs.nixlore.dev>
In-Reply-To: <566867@nixpkgs.nixlore.dev>
References: <566867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566867/commits/8a66a0b8fb36bf8a79c6fbf7b92d7f4dd3c6df93
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/563892 added webapp.asar to
satisfy electron-builder. This unintentionally left it in the app bundle
(in addition to symlinked electron-web), bloating the package by ~140MB
for no good reason.
---
 pkgs/by-name/el/element-desktop/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index 6d206b0d7faf..b658007cd006 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -112,6 +112,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     asar pack tmp-app "$packed"
 
+    # element-web is linked into the output during installPhase.
+    find ./dist -name webapp.asar -delete
+
     runHook postBuild
   '';
 
