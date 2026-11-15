From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smbcrawler: 1.2.0 -> 1.3.0
Date: Sun, 15 Nov 2026 00:02:08 +0000
Message-ID: <588404.patch.d5f29f382321@nixpkgs.nixlore.dev>
In-Reply-To: <588404@nixpkgs.nixlore.dev>
References: <588404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588404/commits/d5f29f382321f7418dd531e9c7c9262ff5b9a98e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SySS-Research/smbcrawler/blob/1.3.0/CHANGELOG.md
---
 pkgs/by-name/sm/smbcrawler/package.nix | 31 ++++++++++++--------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/sm/smbcrawler/package.nix b/pkgs/by-name/sm/smbcrawler/package.nix
index e5635b622304..983b6f2ecb0d 100644
--- a/pkgs/by-name/sm/smbcrawler/package.nix
+++ b/pkgs/by-name/sm/smbcrawler/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "smbcrawler";
-  version = "1.2.0";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SySS-Research";
     repo = "smbcrawler";
     tag = finalAttrs.version;
-    hash = "sha256-9hom/4wNCiBp70s0a3K4dq1BOcoVV+yAeiPQlvQ7yUw=";
+    hash = "sha256-xvoeD97mEadsRdBpZlsBXRnyAkWFu+ifFc7FV0tPNwU=";
   };
 
   build-system = with python3.pkgs; [
@@ -21,24 +21,21 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hatchling
   ];
 
-  dependencies = with python3.pkgs; [
-    click
-    impacket
-    lxml
-    peewee
-    python-libnmap
-    python-magic
-    pyyaml
-    xdg-base-dirs
-    zundler
-  ];
-
-  optional-dependencies = with python3.pkgs; {
-    binary-conversion = [
+  dependencies =
+    with python3.pkgs;
+    [
+      click
+      impacket
+      lxml
       markitdown
+      peewee
+      python-libnmap
+      python-magic
+      pyyaml
+      xdg-base-dirs
+      zundler
     ]
     ++ markitdown.optional-dependencies.all;
-  };
 
   nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
 
