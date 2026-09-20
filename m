From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setupmeta: fix version
Date: Sun, 20 Sep 2026 11:11:30 +0000
Message-ID: <565208.patch.a39a91eb5b0d@nixpkgs.nixlore.dev>
In-Reply-To: <565208@nixpkgs.nixlore.dev>
References: <565208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565208/commits/a39a91eb5b0d882388d707e7c37f44de716cac00
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setupmeta/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/setupmeta/default.nix b/pkgs/development/python-modules/setupmeta/default.nix
index 7c712cf8b69b..808732dcfd85 100644
--- a/pkgs/development/python-modules/setupmeta/default.nix
+++ b/pkgs/development/python-modules/setupmeta/default.nix
@@ -23,6 +23,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-ONl+hFvMkUmPbzbeduCrqidGrKZvbWE0wTvaZMhs64w=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'args["versioning"] = "dev"' 'args["version"] = "${finalAttrs.version}"'
+  '';
+
   preBuild = ''
     export PYGRADLE_PROJECT_VERSION=${finalAttrs.version};
   '';
