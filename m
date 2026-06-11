From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gscreenshot: migrate to pyproject
Date: Thu, 11 Jun 2026 09:20:17 +0000
Message-ID: <530658.patch.18563e8812fd@nixpkgs.nixlore.dev>
In-Reply-To: <530658@nixpkgs.nixlore.dev>
References: <530658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530658/commits/18563e8812fd2e5c95858f14ff399b49f0fc650f
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gscreenshot/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gs/gscreenshot/package.nix b/pkgs/by-name/gs/gscreenshot/package.nix
index a4194489669f..54bf7a92b22d 100644
--- a/pkgs/by-name/gs/gscreenshot/package.nix
+++ b/pkgs/by-name/gs/gscreenshot/package.nix
@@ -20,7 +20,9 @@
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gscreenshot";
   version = "3.11.1";
-  format = "setuptools";
+  pyproject = true;
+
+  build-system = with python3Packages; [ setuptools ];
 
   src = fetchFromGitHub {
     owner = "thenaterhood";
@@ -35,7 +37,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   doCheck = false;
 
   nativeBuildInputs = [ wrapGAppsHook3 ];
-  propagatedBuildInputs = [
+  dependencies = [
     gettext
     gobject-introspection
     gtk3
