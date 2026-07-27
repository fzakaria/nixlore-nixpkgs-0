From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ruff-format: fix build
Date: Mon, 27 Jul 2026 11:51:47 +0000
Message-ID: <546271.patch.b1578675c299@nixpkgs.nixlore.dev>
In-Reply-To: <546271@nixpkgs.nixlore.dev>
References: <546271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546271/commits/b1578675c29929812716b4cbb644f5b72f5c644d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/338583677
---
 pkgs/development/python-modules/ruff-format/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/ruff-format/default.nix b/pkgs/development/python-modules/ruff-format/default.nix
index ec1073f6df4c..e8b29db84b72 100644
--- a/pkgs/development/python-modules/ruff-format/default.nix
+++ b/pkgs/development/python-modules/ruff-format/default.nix
@@ -19,6 +19,13 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-7XWeEcvbsVffaDbGDW2251qaZtUj6Sip3TEs9lytoo8=";
   };
 
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail \
+        'version = "0.5.2"' \
+        'version = "0.5.3"'
+  '';
+
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
     hash = "sha256-D19Irgy8kh14neAJDMlNRQ81qyYB8NNZ25wxjbUk7wk=";
