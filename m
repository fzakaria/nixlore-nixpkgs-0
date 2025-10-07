From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.icalendar: build offline documentation
Date: Tue, 07 Oct 2025 15:35:06 +0000
Message-ID: <449545.patch.1bb0ec5adcf4@nixpkgs.nixlore.dev>
In-Reply-To: <449545@nixpkgs.nixlore.dev>
References: <449545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449545/commits/1bb0ec5adcf4e7d2a78474ee211e5197f191d173
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/icalendar/default.nix            | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/icalendar/default.nix b/pkgs/development/python-modules/icalendar/default.nix
index c483932f3d4f..9da87158c5e0 100644
--- a/pkgs/development/python-modules/icalendar/default.nix
+++ b/pkgs/development/python-modules/icalendar/default.nix
@@ -9,12 +9,19 @@
   tzdata,
   hypothesis,
   pytestCheckHook,
+  sphinxHook,
+  sphinx-copybutton,
+  pydata-sphinx-theme,
 }:
 
 buildPythonPackage rec {
   version = "6.3.1";
   pname = "icalendar";
   pyproject = true;
+  outputs = [
+    "out"
+    "doc"
+  ];
 
   src = fetchFromGitHub {
     owner = "collective";
@@ -39,6 +46,12 @@ buildPythonPackage rec {
     tzdata
   ];
 
+  nativeBuildInputs = [
+    sphinxHook
+    sphinx-copybutton
+    pydata-sphinx-theme
+  ];
+
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
