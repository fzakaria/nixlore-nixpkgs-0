From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3-rounded: 4.20.1 -> 4.21.1
Date: Mon, 13 Jul 2026 10:04:44 +0000
Message-ID: <541376.patch.48aa64a55970@nixpkgs.nixlore.dev>
In-Reply-To: <541376@nixpkgs.nixlore.dev>
References: <541376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541376/commits/48aa64a559702762a594a4db65ea6b6609b86780
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix incorrect setup that still used old release
- migrated to pcre2
---
 pkgs/by-name/i3/i3-rounded/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/i3/i3-rounded/package.nix b/pkgs/by-name/i3/i3-rounded/package.nix
index 01b0e3e4d5aa..92b1046fa1f3 100644
--- a/pkgs/by-name/i3/i3-rounded/package.nix
+++ b/pkgs/by-name/i3/i3-rounded/package.nix
@@ -2,21 +2,24 @@
   fetchFromGitHub,
   lib,
   i3,
-  pcre,
+  pcre2,
 }:
 
+let
+  version = "4.21.1";
+in
 i3.overrideAttrs (oldAttrs: {
   pname = "i3-rounded";
-  version = "4.21.1";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "LinoBigatti";
     repo = "i3-rounded";
-    rev = "524c9f7b50f8c540b2ae3480b242c30d8775f98e";
-    hash = "sha256-lceeP+WZtBLNSDqcNn18MROLtBwj+nXufDs55IMO9Xg=";
+    rev = "v${version}";
+    hash = "sha256-KMpejS89Hg6Mrm94HTNA9mV/6Leu1yo2W1CsD6vGDRo=";
   };
 
-  buildInputs = oldAttrs.buildInputs ++ [ pcre ];
+  buildInputs = oldAttrs.buildInputs ++ [ pcre2 ];
 
   # Some tests are failing.
   doCheck = false;
