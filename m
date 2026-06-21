From: "Leon Schoorl" <leon@qbaylogic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulsar: fix crash reporter
Date: Sun, 21 Jun 2026 22:50:47 +0000
Message-ID: <534068.patch.378022ee108b@nixpkgs.nixlore.dev>
In-Reply-To: <534068@nixpkgs.nixlore.dev>
References: <534068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534068/commits/378022ee108b416354e03254065fb9a397e0c3e3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulsar/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pu/pulsar/package.nix b/pkgs/by-name/pu/pulsar/package.nix
index aae58f5cd2ad..63455c752aa4 100644
--- a/pkgs/by-name/pu/pulsar/package.nix
+++ b/pkgs/by-name/pu/pulsar/package.nix
@@ -166,6 +166,8 @@ stdenv.mkDerivation (finalAttrs: {
       $opt/resources/app/ppm/bin/node
     patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
       $opt/resources/app.asar.unpacked/node_modules/symbol-provider-ctags/vendor/ctags-linux
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      $opt/chrome_crashpad_handler
 
     # Replace the bundled git with the one from nixpkgs
     dugite=$opt/resources/app.asar.unpacked/node_modules/dugite
