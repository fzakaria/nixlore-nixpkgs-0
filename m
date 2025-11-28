From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.qiskit-finance: mark as broken
Date: Fri, 28 Nov 2025 13:32:20 +0000
Message-ID: <465944.patch.733b092f5b74@nixpkgs.nixlore.dev>
In-Reply-To: <465944@nixpkgs.nixlore.dev>
References: <465944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465944/commits/733b092f5b74c868fe0bc486d6e97bf24d1d9ec8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1c4c41089364ee19cb6ab66a52b0704880494b84)
---
 pkgs/development/python-modules/qiskit-finance/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/qiskit-finance/default.nix b/pkgs/development/python-modules/qiskit-finance/default.nix
index df1c08e3e66e..c8f778e840a8 100644
--- a/pkgs/development/python-modules/qiskit-finance/default.nix
+++ b/pkgs/development/python-modules/qiskit-finance/default.nix
@@ -78,6 +78,8 @@ buildPythonPackage rec {
   pytestFlags = [ "--durations=10" ];
 
   meta = with lib; {
+    # broken because it depends on qiskit-algorithms which is not yet packaged in nixpkgs
+    broken = true;
     description = "Software for developing quantum computing programs";
     homepage = "https://qiskit.org";
     downloadPage = "https://github.com/QISKit/qiskit-optimization/releases";
