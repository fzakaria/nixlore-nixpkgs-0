From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gguf: fix gguf-editor-gui
Date: Wed, 27 May 2026 12:38:17 +0000
Message-ID: <524827.patch.46e4896a4752@nixpkgs.nixlore.dev>
In-Reply-To: <524827@nixpkgs.nixlore.dev>
References: <524827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524827/commits/46e4896a4752381d9f5e164dab44abe7b23bcf60
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would previously fail on start with:
ModuleNotFoundError: No module named 'PySide6'.
---
 pkgs/development/python-modules/gguf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/gguf/default.nix b/pkgs/development/python-modules/gguf/default.nix
index d4a4e30e0bf6..b281b2b4e9d9 100644
--- a/pkgs/development/python-modules/gguf/default.nix
+++ b/pkgs/development/python-modules/gguf/default.nix
@@ -36,6 +36,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     numpy
+    pyside6
     pyyaml
     requests
     tqdm
