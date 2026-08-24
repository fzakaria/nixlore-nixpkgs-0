From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] time-decode: 9.0.0 -> 10.4.0
Date: Mon, 24 Aug 2026 22:28:30 +0000
Message-ID: <556240.patch.e22c712c178d@nixpkgs.nixlore.dev>
In-Reply-To: <556240@nixpkgs.nixlore.dev>
References: <556240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556240/commits/e22c712c178d2202e2bdb5ea72d340f09879aeec
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/digitalsleuth/time_decode/releases/tag/v10.4.0
---
 pkgs/by-name/ti/time-decode/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/time-decode/package.nix b/pkgs/by-name/ti/time-decode/package.nix
index 931c72f481ae..5b821396eb3a 100644
--- a/pkgs/by-name/ti/time-decode/package.nix
+++ b/pkgs/by-name/ti/time-decode/package.nix
@@ -6,23 +6,26 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "time-decode";
-  version = "9.0.0";
+  version = "10.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "digitalsleuth";
     repo = "time_decode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kydH5WN2PELq6YnoSBFRsyVnxL+0r09WxXuqFANXuNs=";
+    hash = "sha256-MZ876fQ1Si3P+OOaO7G3uQY7WGcTQMryig5rM4nvGrc=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [ setuptools ];
+  build-system = with python3.pkgs; [ setuptools ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
+    bbpb
     colorama
     juliandate
+    prettytable
     pyqt6
     python-dateutil
+    python-ulid
     pytz
     tzdata
   ];
