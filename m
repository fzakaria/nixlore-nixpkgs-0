From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] alpaca: 8.3.1 -> 8.5.0
Date: Fri, 12 Dec 2025 22:23:57 +0000
Message-ID: <470269.patch.e8744183802b@nixpkgs.nixlore.dev>
In-Reply-To: <470269@nixpkgs.nixlore.dev>
References: <470269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470269/commits/e8744183802b3e67f3c8de6145c414001547917b
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 17403112f6b68e56fad3e0b7878278856e6ec311)
---
 pkgs/by-name/al/alpaca/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
index 508f03ffc0a0..b7e154f45a39 100644
--- a/pkgs/by-name/al/alpaca/package.nix
+++ b/pkgs/by-name/al/alpaca/package.nix
@@ -22,7 +22,6 @@
   pipewire,
   glib-networking,
   bash,
-  fetchpatch,
 }:
 
 let
@@ -34,24 +33,16 @@ let
 in
 pythonPackages.buildPythonApplication rec {
   pname = "alpaca";
-  version = "8.3.1";
+  version = "8.5.0";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "Jeffser";
     repo = "Alpaca";
     tag = version;
-    hash = "sha256-X3kITzZBcpN3kYDiT2PTu9UvuWQ/XSq3tVYYMa1btnY=";
+    hash = "sha256-1/Tg1L7/6ODhSdHYiEky5E33cNC5ZTCzLNd369yTz7o=";
   };
 
-  # TODO: remove in the next release
-  patches = [
-    (fetchpatch {
-      url = "https://patch-diff.githubusercontent.com/raw/Jeffser/Alpaca/pull/1043.patch";
-      hash = "sha256-y0NiT0FvyB/fKvi+5E0hSzDs1Ds2ydqRO1My83bnmYY=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace src/widgets/activities/terminal.py \
       --replace-fail "['bash', '-c', ';\n'.join(self.prepare_script())]," "['${bash}/bin/bash', '-c', ';\n'.join(self.prepare_script())],"
