From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/53] python3Packages.fastuuid: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:45 +0000
Message-ID: <598188.patch.e83c74a10ae1@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/e83c74a10ae148b5b3ea8d4d4af92e8c670bdc53
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastuuid/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/fastuuid/default.nix b/pkgs/development/python-modules/fastuuid/default.nix
index 8c4cbe6d623f..c1596482bcc7 100644
--- a/pkgs/development/python-modules/fastuuid/default.nix
+++ b/pkgs/development/python-modules/fastuuid/default.nix
@@ -5,6 +5,7 @@
   lib,
   pytestCheckHook,
   rustPlatform,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -43,6 +44,8 @@ buildPythonPackage rec {
     "tests/test_benchmarks.py"
   ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     changelog = "https://github.com/fastuuid/fastuuid/releases/tag/${src.tag}";
     description = "CPython bindings to Rust's UUID library";
