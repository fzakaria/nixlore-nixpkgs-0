From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sfrbox-api: 0.1.2 -> 0.2.1
Date: Fri, 23 Oct 2026 23:42:04 +0000
Message-ID: <578093.patch.6f075950b5b7@nixpkgs.nixlore.dev>
In-Reply-To: <578093@nixpkgs.nixlore.dev>
References: <578093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578093/commits/6f075950b5b79ca5b5808bdc4e4ffd69069bbabf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/hacf-fr/sfrbox-api/releases/tag/v0.2.1
---
 pkgs/development/python-modules/sfrbox-api/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sfrbox-api/default.nix b/pkgs/development/python-modules/sfrbox-api/default.nix
index debec229b13d..3cfe3f742a6f 100644
--- a/pkgs/development/python-modules/sfrbox-api/default.nix
+++ b/pkgs/development/python-modules/sfrbox-api/default.nix
@@ -16,19 +16,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sfrbox-api";
-  version = "0.1.2";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hacf-fr";
     repo = "sfrbox-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yyfCc36egn5qKZwPpWTndfq0ShacEEEV2PW8FMzjF6k=";
+    hash = "sha256-hW/FvUngMOIw1GNIKnx19VDYRyHod/VqJRyZsDhuuPc=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.12.21,<0.13" "uv_build"
+      --replace-fail "uv_build>=0.13.1,<0.14" "uv_build"
   '';
 
   build-system = [ uv-build ];
