From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.python3-sipsimple: fix build
Date: Wed, 21 Oct 2026 07:48:59 +0000
Message-ID: <576727.patch.4debf4c1dd6b@nixpkgs.nixlore.dev>
In-Reply-To: <576727@nixpkgs.nixlore.dev>
References: <576727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576727/commits/4debf4c1dd6bf60bf337264f9bea7b2887532a34
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python3-sipsimple/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/python3-sipsimple/default.nix b/pkgs/development/python-modules/python3-sipsimple/default.nix
index 4294846dc3b4..85a9d3e04689 100644
--- a/pkgs/development/python-modules/python3-sipsimple/default.nix
+++ b/pkgs/development/python-modules/python3-sipsimple/default.nix
@@ -59,6 +59,11 @@ buildPythonPackage (finalAttrs: {
       --replace-fail '__version__ = "5.3.3"' '__version__ = "${finalAttrs.version}"'
   '';
 
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=int-conversion"
+    "-Wno-error=implicit-function-declaration"
+  ];
+
   nativeBuildInputs = [
     pkg-config
   ];
