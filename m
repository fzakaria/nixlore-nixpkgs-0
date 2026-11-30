From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.desktop-notifier: 6.2.0 -> 6.3.0
Date: Mon, 30 Nov 2026 18:43:21 +0000
Message-ID: <595706.patch.fc80780e2d06@nixpkgs.nixlore.dev>
In-Reply-To: <595706@nixpkgs.nixlore.dev>
References: <595706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595706/commits/fc80780e2d067c1ad45de297319c06fc96d16636
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/desktop-notifier/default.nix    | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/desktop-notifier/default.nix b/pkgs/development/python-modules/desktop-notifier/default.nix
index aba7f930b7f4..a43524c88126 100644
--- a/pkgs/development/python-modules/desktop-notifier/default.nix
+++ b/pkgs/development/python-modules/desktop-notifier/default.nix
@@ -5,28 +5,30 @@
   fetchFromGitHub,
   setuptools,
   bidict,
+  immutabledict,
   packaging,
   typing-extensions,
   dbus-fast,
   rubicon-objc,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "desktop-notifier";
-  version = "6.2.0";
+  version = "6.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SamSchott";
     repo = "desktop-notifier";
-    tag = "v${version}";
-    hash = "sha256-VVbBKhGCtdsNOfRJPpDk9wwsTtdEwbTSZjheXLydO70=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-b4y3o49eWqynhf3+dyWOzsBkg0ukJf1BQZ+bVRigCkk=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     bidict
+    immutabledict
     packaging
     typing-extensions
   ]
@@ -41,8 +43,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for cross-platform desktop notifications";
     homepage = "https://github.com/samschott/desktop-notifier";
-    changelog = "https://github.com/samschott/desktop-notifier/releases/tag/${src.tag}";
+    changelog = "https://github.com/samschott/desktop-notifier/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sfrijters ];
   };
-}
+})
