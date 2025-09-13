From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.invisible-watermark: disable auto update
Date: Sat, 13 Sep 2025 18:26:01 +0000
Message-ID: <442695.patch.ebe97e5ad5f1@nixpkgs.nixlore.dev>
In-Reply-To: <442695@nixpkgs.nixlore.dev>
References: <442695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442695/commits/ebe97e5ad5f16b0d62317bf873d9690b9106b1aa
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no Git tag for the latest version, so the update script gets confused. To avoid the update script downgrading the version, disable automatic updates.
---
 pkgs/development/python-modules/invisible-watermark/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/invisible-watermark/default.nix b/pkgs/development/python-modules/invisible-watermark/default.nix
index 00ca42d94b22..31ac39da8103 100644
--- a/pkgs/development/python-modules/invisible-watermark/default.nix
+++ b/pkgs/development/python-modules/invisible-watermark/default.nix
@@ -24,6 +24,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ShieldMnt";
     repo = "invisible-watermark";
+    # nixpkgs-update: no auto update
     rev = "e58e451cff7e092457cd915e445b1a20b64a7c8f"; # No git tag, see https://github.com/ShieldMnt/invisible-watermark/issues/22
     hash = "sha256-6SjVpKFtiiLLU7tZ3hBQr0KT/YEQyywJj0e21/dJRzk=";
   };
