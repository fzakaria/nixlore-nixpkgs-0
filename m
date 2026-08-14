From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asdf-astropy: unbreak, ignore CacheMissingWarning
Date: Fri, 14 Aug 2026 22:03:34 +0000
Message-ID: <552806.patch.baf2dbb373be@nixpkgs.nixlore.dev>
In-Reply-To: <552806@nixpkgs.nixlore.dev>
References: <552806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552806/commits/baf2dbb373bec9be961d6861dd18626ac4fad057
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/341851861
---
 pkgs/development/python-modules/asdf-astropy/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/asdf-astropy/default.nix b/pkgs/development/python-modules/asdf-astropy/default.nix
index 43a90ab87919..e7bb9c4f1020 100644
--- a/pkgs/development/python-modules/asdf-astropy/default.nix
+++ b/pkgs/development/python-modules/asdf-astropy/default.nix
@@ -58,6 +58,12 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  pytestFlags = [
+    # This warning-turned-error blocks test collection
+    # E astropy.utils.data.CacheMissingWarning: /build/.home/.cache/astropy/download/url does not exist
+    "-Wignore::astropy.utils.data.CacheMissingWarning"
+  ];
+
   pythonImportsCheck = [ "asdf_astropy" ];
 
   meta = {
