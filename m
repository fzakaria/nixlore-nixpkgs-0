From: "Philippe Laflamme" <philippe.laflamme@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ustreamer: make available as python package
Date: Mon, 18 May 2026 15:18:33 +0000
Message-ID: <521619.patch.c7368a7fc63f@nixpkgs.nixlore.dev>
In-Reply-To: <521619@nixpkgs.nixlore.dev>
References: <521619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521619/commits/c7368a7fc63fbcaef0d120f3497070f915a749ce
X-GitHub-Login: plaflamme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes `ustreamer`'s python module available as
`pythonPackages.ustreamer`.
---
 pkgs/top-level/python-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 23139cad77a1..08cdb1066173 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21662,6 +21662,13 @@ self: super: with self; {
 
   usort = callPackage ../development/python-modules/usort { };
 
+  ustreamer = toPythonModule (
+    pkgs.ustreamer.override {
+      python3Packages = self;
+      withPython = true;
+    }
+  );
+
   utils = callPackage ../development/python-modules/utils { };
 
   utitools = callPackage ../development/python-modules/utitools { };
