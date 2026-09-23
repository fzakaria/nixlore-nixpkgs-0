From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.capa: mark as broken on darwin
Date: Wed, 23 Sep 2026 17:51:24 +0000
Message-ID: <566276.patch.ac544c04a92b@nixpkgs.nixlore.dev>
In-Reply-To: <566276@nixpkgs.nixlore.dev>
References: <566276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566276/commits/ac544c04a92b2cd79c7de492b4fddb3ca36c8a60
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/capa/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/capa/default.nix b/pkgs/development/python-modules/capa/default.nix
index 4aeb280f6ad1..1506aaa429d5 100644
--- a/pkgs/development/python-modules/capa/default.nix
+++ b/pkgs/development/python-modules/capa/default.nix
@@ -32,6 +32,7 @@
   sarif-om,
   setuptools-scm,
   setuptools,
+  stdenv, # for meta.broken
   stix2,
   types-colorama,
   types-protobuf,
@@ -127,5 +128,8 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "capa";
+    # Never built on darwin since first introduction in nixpkgs
+    # see https://hydra.nixos.org/build/345235630
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
