From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.minify-html: fix build on darwin
Date: Mon, 13 Jul 2026 15:37:38 +0000
Message-ID: <541500.patch.2ee0febae7b5@nixpkgs.nixlore.dev>
In-Reply-To: <541500@nixpkgs.nixlore.dev>
References: <541500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541500/commits/2ee0febae7b535397af3333e231f3e8fa9918263
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maturin >= 1.13.0 doesn't add `-undefined dynamic_lookup` because
it finds the flags in minify-html-python/.cargo/config, but cargo
doesn't look there so neither system adds the flags.

see https://github.com/NixOS/nixpkgs/issues/541257 for more info
---
 pkgs/development/python-modules/minify-html/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/minify-html/default.nix b/pkgs/development/python-modules/minify-html/default.nix
index 0cd4728defed..4f447b726695 100644
--- a/pkgs/development/python-modules/minify-html/default.nix
+++ b/pkgs/development/python-modules/minify-html/default.nix
@@ -23,6 +23,12 @@ buildPythonPackage rec {
     hash = "sha256-K0m+rM0dcosAOl5jYdh9CSRrL/Vuk1ATWHPQJbLxvRw=";
   };
 
+  # The sdist's nested .cargo/config makes maturin >= 1.13.0 skip adding
+  # `-undefined dynamic_lookup` but cargo never reads it, dropping the flag
+  postPatch = ''
+    rm -r minify-html-python/.cargo
+  '';
+
   nativeBuildInputs = with rustPlatform; [
     cargoSetupHook
     maturinBuildHook
