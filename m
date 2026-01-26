From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beets: disable for Python 3.14
Date: Mon, 26 Jan 2026 08:44:03 +0000
Message-ID: <483907.patch.129d05c889f4@nixpkgs.nixlore.dev>
In-Reply-To: <483907@nixpkgs.nixlore.dev>
References: <483907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483907/commits/129d05c889f4f28e62a26af65cb0803b327a91f6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking https://github.com/beetbox/beets/issues/6232 .
---
 pkgs/development/python-modules/beets/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index 4fe0608dc154..175a63c4bc7f 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -27,6 +27,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  pythonAtLeast,
   fetchFromGitHub,
 
   # build-system
@@ -119,6 +120,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-H3jcEHyK13+RHVlV4zp+8M3LZ0Jc2FdmAbLpekGozLA=";
   };
   pyproject = true;
+  # Waiting for https://github.com/beetbox/beets/pull/6267
+  disabled = pythonAtLeast "3.14";
 
   patches = [
     # Bash completion fix for Nix
