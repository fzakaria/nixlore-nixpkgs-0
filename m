From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python3Packages.tinygrad: relax the z3-solver dependency
Date: Wed, 28 Oct 2026 08:09:17 +0000
Message-ID: <579961.patch.728c5a2e0c5c@nixpkgs.nixlore.dev>
In-Reply-To: <579961@nixpkgs.nixlore.dev>
References: <579961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579961/commits/728c5a2e0c5c00f8ffb918144f2fb04d18560529
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the z3-solver distribution metadata now supplied by Z3.
Relax the optional test dependency to use the packaged Z3 version.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/python-modules/tinygrad/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index 16557b917f80..29fb281bdc6e 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -129,6 +129,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [ "z3-solver" ];
+
   optional-dependencies = lib.fix (self: {
     testing_minimal = [
       hypothesis
