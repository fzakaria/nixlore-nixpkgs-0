From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.srt: migrate to pyproject
Date: Thu, 06 Aug 2026 15:36:37 +0000
Message-ID: <549910.patch.4e5bd3d5408f@nixpkgs.nixlore.dev>
In-Reply-To: <549910@nixpkgs.nixlore.dev>
References: <549910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549910/commits/4e5bd3d5408f76e924ede5323f107781db531f55
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/srt/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/srt/default.nix b/pkgs/development/python-modules/srt/default.nix
index af45188083b9..744c88c982bf 100644
--- a/pkgs/development/python-modules/srt/default.nix
+++ b/pkgs/development/python-modules/srt/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   hypothesis,
   pytestCheckHook,
 }:
@@ -9,13 +10,15 @@
 buildPythonPackage rec {
   pname = "srt";
   version = "3.5.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-SIQxUEOk8HQP0fh47WyqN2rAbXDhNfMGptxEYy7tDMA=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
