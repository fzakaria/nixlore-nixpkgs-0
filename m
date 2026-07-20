From: "bepz" <bepz@bepz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.android-backup: migrate to pyproject
Date: Mon, 20 Jul 2026 18:25:28 +0000
Message-ID: <543930.patch.08301f0a99a9@nixpkgs.nixlore.dev>
In-Reply-To: <543930@nixpkgs.nixlore.dev>
References: <543930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543930/commits/08301f0a99a90f1f267fe9c94b77329abf99c864
X-GitHub-Login: bepz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/android-backup/default.nix            | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/android-backup/default.nix b/pkgs/development/python-modules/android-backup/default.nix
index 26085e21267d..7e87f39fd5a4 100644
--- a/pkgs/development/python-modules/android-backup/default.nix
+++ b/pkgs/development/python-modules/android-backup/default.nix
@@ -4,21 +4,24 @@
   fetchFromGitHub,
   pycrypto,
   python,
+  setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "android-backup";
   version = "0.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bluec0re";
     repo = "android-backup-tools";
     rev = "v${finalAttrs.version}";
-    sha256 = "0c436hv64ddqrjs77pa7z6spiv49pjflbmgg31p38haj5mzlrqvw";
+    hash = "sha256-fONMfy1SQTRuGO/VRZ28iex4tflH3XO0zLg1YjY0gzA=";
   };
 
-  propagatedBuildInputs = [ pycrypto ];
+  build-system = [ setuptools ];
+
+  dependencies = [ pycrypto ];
 
   checkPhase = ''
     ${python.interpreter} -m android_backup.tests
