From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.steampy: fix metadata build failure
Date: Mon, 03 Aug 2026 02:39:30 +0000
Message-ID: <548646.patch.b93deef0cacc@nixpkgs.nixlore.dev>
In-Reply-To: <548646@nixpkgs.nixlore.dev>
References: <548646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548646/commits/b93deef0caccee66a0389de1ea2109a5152143f0
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/steampy/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/steampy/default.nix b/pkgs/development/python-modules/steampy/default.nix
index dc3f48c16b93..7aa0059f885d 100644
--- a/pkgs/development/python-modules/steampy/default.nix
+++ b/pkgs/development/python-modules/steampy/default.nix
@@ -27,6 +27,12 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-dGcqJGRQ88vXy+x2U+ykutP4RnzTUqJlmhXmcr+4maE=";
   };
 
+  postPatch = ''
+    # https://github.com/bukson/steampy/pull/463
+    substituteInPlace ./setup.py --replace-fail \
+      '1.2.0' '1.2.1'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
