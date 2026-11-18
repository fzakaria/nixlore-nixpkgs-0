From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reflex: unbreak
Date: Wed, 18 Nov 2026 00:07:56 +0000
Message-ID: <589698.patch.030a81d3d997@nixpkgs.nixlore.dev>
In-Reply-To: <589698@nixpkgs.nixlore.dev>
References: <589698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589698/commits/030a81d3d997231912da0461fd84e436b4c04815
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reflex-release had to relax hatch https://hydra.nixos.org/build/353193727
---
 pkgs/development/python-modules/reflex/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index 6bdf61d59c81..6c5707b3569f 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -91,6 +91,9 @@ let
       postPatch =
         lib.optionalString (pname == "reflex-release") ''
           substituteInPlace pyproject.toml \
+            --replace-fail \
+              '"hatchling == 1.31.0"' \
+              '"hatchling"' \
             --replace-fail \
               '"uv-dynamic-versioning == 0.14.0"' \
               '"uv-dynamic-versioning"'
