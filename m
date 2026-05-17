From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencode-desktop: relax bun version check to warning
Date: Sun, 17 May 2026 19:45:27 +0000
Message-ID: <521356.patch.ca81c69ac828@nixpkgs.nixlore.dev>
In-Reply-To: <521356@nixpkgs.nixlore.dev>
References: <521356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521356/commits/ca81c69ac828babd084c289d0ad875238b311df0
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode-desktop/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index 8f2efe9ed76a..2af9b61a87bb 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -67,6 +67,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # isn't patched for Nix. Disable it at source.
     substituteInPlace packages/desktop/src/main/constants.ts \
       --replace-fail 'app.isPackaged && CHANNEL !== "dev"' 'false'
+
+    # Relax Bun version check to be a warning instead of an error
+    substituteInPlace packages/script/src/index.ts \
+      --replace-fail 'throw new Error(`This script requires bun@''${expectedBunVersionRange}' \
+                     'console.warn(`Warning: This script requires bun@''${expectedBunVersionRange}'
   '';
 
   configurePhase = ''
