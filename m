From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.temporalio: Add NixOS test to passthru.tests
Date: Sun, 24 Aug 2025 13:01:59 +0000
Message-ID: <436466.patch.097eec36759a@nixpkgs.nixlore.dev>
In-Reply-To: <436466@nixpkgs.nixlore.dev>
References: <436466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436466/commits/097eec36759a1cbface8f615c0794ba937ec90b3
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/temporalio/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/temporalio/default.nix b/pkgs/development/python-modules/temporalio/default.nix
index 53c977258832..7a0da27c77cb 100644
--- a/pkgs/development/python-modules/temporalio/default.nix
+++ b/pkgs/development/python-modules/temporalio/default.nix
@@ -7,6 +7,7 @@
   maturin,
   nexusrpc,
   nix-update-script,
+  nixosTests,
   pythonOlder,
   poetry-core,
   protobuf5,
@@ -79,7 +80,10 @@ buildPythonPackage rec {
     "temporalio.worker"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = { inherit (nixosTests) temporal; };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Temporal Python SDK";
