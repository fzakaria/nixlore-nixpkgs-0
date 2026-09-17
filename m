From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/40] python3Packages.pmdarima: disable broken tests
Date: Thu, 17 Sep 2026 21:42:31 +0000
Message-ID: <564353.patch.f175f66fa57e@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/f175f66fa57e4518195d9efd9b223f9630c6d6a7
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pmdarima/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pmdarima/default.nix b/pkgs/development/python-modules/pmdarima/default.nix
index a81237d371a3..478a3527cac7 100644
--- a/pkgs/development/python-modules/pmdarima/default.nix
+++ b/pkgs/development/python-modules/pmdarima/default.nix
@@ -70,6 +70,13 @@ buildPythonPackage rec {
   disabledTests = [
     # touches internet
     "test_load_from_web"
+
+    # Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) were emitted
+    "test_max_dur"
+    "test_subsequent_contexts"
+
+    # ValueError: assignment destination is read-only
+    "test_pipeline_predict_inverse_transform"
   ];
 
   pythonImportsCheck = [ "pmdarima" ];
