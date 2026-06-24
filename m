From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.rns: add `passthru.withLxmf`
Date: Wed, 24 Jun 2026 20:57:38 +0000
Message-ID: <535074.patch.ad95a8f36e1c@nixpkgs.nixlore.dev>
In-Reply-To: <535074@nixpkgs.nixlore.dev>
References: <535074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535074/commits/ad95a8f36e1c69e1768e8e283e01fffe7541128e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rns/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/rns/default.nix b/pkgs/development/python-modules/rns/default.nix
index d2254cd71709..c9d908267756 100644
--- a/pkgs/development/python-modules/rns/default.nix
+++ b/pkgs/development/python-modules/rns/default.nix
@@ -10,6 +10,8 @@
   replaceVars,
   setuptools,
   versionCheckHook,
+  rns,
+  lxmf,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -45,6 +47,10 @@ buildPythonPackage (finalAttrs: {
 
   versionCheckProgram = "${placeholder "out"}/bin/rncp";
 
+  passthru.withLxmf = rns.overridePythonAttrs (old: {
+    dependencies = (old.dependencies or [ ]) ++ [ lxmf.withoutRns ];
+  });
+
   meta = {
     description = "Cryptography-based networking stack for wide-area networks";
     homepage = "https://reticulum.network";
