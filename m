From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pelican: fix build
Date: Sun, 08 Mar 2026 11:53:12 +0000
Message-ID: <497880.patch.ded56f99d86d@nixpkgs.nixlore.dev>
In-Reply-To: <497880@nixpkgs.nixlore.dev>
References: <497880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497880/commits/ded56f99d86d6c2d7fa448950f06350dddea20e0
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pelican/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pelican/default.nix b/pkgs/development/python-modules/pelican/default.nix
index 4876ceca3051..d5e090bee2a9 100644
--- a/pkgs/development/python-modules/pelican/default.nix
+++ b/pkgs/development/python-modules/pelican/default.nix
@@ -98,6 +98,8 @@ buildPythonPackage rec {
   pytestFlags = [
     # DeprecationWarning: 'jinja2.Markup' is deprecated and...
     "-Wignore::DeprecationWarning"
+    # PendingDeprecationWarning: `Publisher.set_components()` will be removed in ...
+    "-Wignore::PendingDeprecationWarning"
   ];
 
   disabledTests = [
