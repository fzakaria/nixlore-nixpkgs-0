From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/53] python3Packages.kbnf: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:48 +0000
Message-ID: <598188.patch.7566b64ce8be@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/7566b64ce8bef5335f064c6b17ab3d97e02dfe20
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kbnf/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/kbnf/default.nix b/pkgs/development/python-modules/kbnf/default.nix
index fa60abf8505c..5a5c93eecf79 100644
--- a/pkgs/development/python-modules/kbnf/default.nix
+++ b/pkgs/development/python-modules/kbnf/default.nix
@@ -6,6 +6,7 @@
   numpy,
   triton,
   torch,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -51,6 +52,8 @@ buildPythonPackage rec {
     "kbnf"
   ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     description = "Fast constrained decoding engine based on context free grammar";
     homepage = "https://pypi.org/project/kbnf/";
