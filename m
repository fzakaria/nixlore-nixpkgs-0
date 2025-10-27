From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python31{2,3}.pkgs.uncertainties: disable flaky tests
Date: Mon, 27 Oct 2025 13:57:04 +0000
Message-ID: <456207.patch.aad10bf5b29c@nixpkgs.nixlore.dev>
In-Reply-To: <456207@nixpkgs.nixlore.dev>
References: <456207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456207/commits/aad10bf5b29cb462e5dbd69b9f0ef0d92d58b3c7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #456174 .
---
 pkgs/development/python-modules/uncertainties/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/uncertainties/default.nix b/pkgs/development/python-modules/uncertainties/default.nix
index a54accfa3516..5b130b5ffea9 100644
--- a/pkgs/development/python-modules/uncertainties/default.nix
+++ b/pkgs/development/python-modules/uncertainties/default.nix
@@ -38,6 +38,11 @@ buildPythonPackage rec {
   ]
   ++ optional-dependencies.arrays;
 
+  disabledTests = [
+    # Flaky tests, see: https://github.com/lmfit/uncertainties/issues/343
+    "test_repeated_summation_complexity"
+  ];
+
   pythonImportsCheck = [ "uncertainties" ];
 
   meta = {
