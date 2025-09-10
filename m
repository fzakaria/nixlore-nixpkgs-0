From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textual-paint: drop
Date: Wed, 10 Sep 2025 12:16:31 +0000
Message-ID: <441749.patch.4ef78e2cf453@nixpkgs.nixlore.dev>
In-Reply-To: <441749@nixpkgs.nixlore.dev>
References: <441749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441749/commits/4ef78e2cf45370169dff0c89c17f4f9201c82c32
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build has been failing for a long time, and since the upstream project hasn’t been actively updating dependency versions, maintaining it has become very difficult.
---
 pkgs/by-name/te/textual-paint/package.nix | 81 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 81 deletions(-)
 delete mode 100644 pkgs/by-name/te/textual-paint/package.nix

diff --git a/pkgs/by-name/te/textual-paint/package.nix b/pkgs/by-name/te/textual-paint/package.nix
deleted file mode 100644
index a512c4e173b7..000000000000
--- a/pkgs/by-name/te/textual-paint/package.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-  fetchPypi,
-  fetchpatch,
-}:
-
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = _: super: {
-      pillow = super.pillow.overridePythonAttrs rec {
-        version = "9.5.0";
-        format = "pyproject";
-
-        src = fetchPypi {
-          pname = "Pillow";
-          inherit version;
-          hash = "sha256-v1SEedM2cm16Ds6252fhefveN4M65CeUYCYxoHDWMPE=";
-        };
-
-        patches = [
-          # fix type handling for include and lib directories
-          (fetchpatch {
-            url = "https://github.com/python-pillow/Pillow/commit/0ec0a89ead648793812e11739e2a5d70738c6be5.patch";
-            hash = "sha256-m5R5fLflnbJXbRxFlTjT2X3nKdC05tippMoJUDsJmy0=";
-          })
-        ];
-      };
-
-      textual = super.textual.overridePythonAttrs rec {
-        version = "0.27.0";
-
-        src = fetchFromGitHub {
-          owner = "Textualize";
-          repo = "textual";
-          rev = "v${version}";
-          hash = "sha256-ag+sJFprYW3IpH+BiMR5eSRUFMBeVuOnF6GTTuXGBHw=";
-        };
-      };
-    };
-  };
-in
-
-python.pkgs.buildPythonApplication rec {
-  pname = "textual-paint";
-  version = "0.1.0";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "1j01";
-    repo = "textual-paint";
-    rev = "v${version}";
-    hash = "sha256-ubBWK4aoa9+wyUED7CmWwjknWsWauR/mkurDgkKDiY8=";
-  };
-
-  nativeBuildInputs = [
-    python.pkgs.setuptools
-    python.pkgs.wheel
-  ];
-
-  propagatedBuildInputs = with python.pkgs; [
-    pillow
-    pyfiglet
-    pyperclip
-    rich
-    stransi
-    textual
-  ];
-
-  pythonImportsCheck = [ "textual_paint" ];
-
-  meta = with lib; {
-    description = "TUI image editor inspired by MS Paint";
-    homepage = "https://github.com/1j01/textual-paint";
-    license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
-    mainProgram = "textual-paint";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d9387656098c..882518975366 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2355,6 +2355,7 @@ mapAliases {
   tepl = libgedit-tepl; # Added 2024-04-29
   termplay = throw "'termplay' has been removed due to lack of maintenance upstream"; # Added 2025-01-25
   testVersion = testers.testVersion; # Added 2022-04-20
+  textual-paint = throw "'textual-paint' has been removed as it is broken"; # Added 2025-09-10
   texinfo4 = throw "'texinfo4' has been removed in favor of the latest version"; # Added 2025-06-08
   tezos-rust-libs = ligo; # Added 2025-06-03
   tfplugindocs = terraform-plugin-docs; # Added 2023-11-01
