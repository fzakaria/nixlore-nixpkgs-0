From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.qiskit-optimization: mark as broken
Date: Fri, 28 Nov 2025 13:32:19 +0000
Message-ID: <465944.patch.49a526a23c9d@nixpkgs.nixlore.dev>
In-Reply-To: <465944@nixpkgs.nixlore.dev>
References: <465944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465944/commits/49a526a23c9d9e8c43b2822aa3e07e568ee19491
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9df488989d59cc00278109df6b0420e542284060)
---
 pkgs/development/python-modules/qiskit-optimization/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/qiskit-optimization/default.nix b/pkgs/development/python-modules/qiskit-optimization/default.nix
index 346930ce00bb..c27b5577ea96 100644
--- a/pkgs/development/python-modules/qiskit-optimization/default.nix
+++ b/pkgs/development/python-modules/qiskit-optimization/default.nix
@@ -61,6 +61,8 @@ buildPythonPackage rec {
   pytestFlags = [ "--durations=10" ];
 
   meta = with lib; {
+    # broken because it depends on qiskit-algorithms which is not yet packaged in nixpkgs
+    broken = true;
     description = "Software for developing quantum computing programs";
     homepage = "https://qiskit.org";
     downloadPage = "https://github.com/QISKit/qiskit-optimization/releases";
