From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] calamares-nixos-extensions: add calamares-nixos to passthru.tests
Date: Mon, 05 Oct 2026 18:57:42 +0000
Message-ID: <570583.patch.f6a081b8794e@nixpkgs.nixlore.dev>
In-Reply-To: <570583@nixpkgs.nixlore.dev>
References: <570583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570583/commits/f6a081b8794e90afde71cae8b4b48c0109969126
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calamares-nixos-extensions/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/package.nix b/pkgs/by-name/ca/calamares-nixos-extensions/package.nix
index 3ad84efb00aa..e5f1fbb1746f 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/package.nix
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/package.nix
@@ -8,6 +8,9 @@
 
   optimizeSvgGraphics ? true,
   svgo,
+
+  # for passthru.tests
+  calamares-nixos,
 }:
 
 let
@@ -148,6 +151,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit screenshots branding;
+    tests = {
+      inherit calamares-nixos;
+    };
   };
 
   meta = {
