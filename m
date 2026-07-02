From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.torchaudio: add missing test dependency
Date: Thu, 02 Jul 2026 08:18:37 +0000
Message-ID: <537723.patch.be433ff95921@nixpkgs.nixlore.dev>
In-Reply-To: <537723@nixpkgs.nixlore.dev>
References: <537723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537723/commits/be433ff95921c4024708cdcb7823724cb6f3a372
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchaudio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
index d851972fc827..1b905344e79f 100644
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -15,6 +15,7 @@
   torchcodec,
 
   # tests
+  expecttest,
   inflect,
   parameterized,
   pytestCheckHook,
@@ -104,6 +105,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pythonImportsCheck = [ "torchaudio" ];
 
   nativeCheckInputs = [
+    expecttest
     inflect
     parameterized
     pytestCheckHook
