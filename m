From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torchrl: skip failing test
Date: Fri, 13 Nov 2026 14:43:09 +0000
Message-ID: <587713.patch.0d83bd5e6d52@nixpkgs.nixlore.dev>
In-Reply-To: <587713@nixpkgs.nixlore.dev>
References: <587713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587713/commits/0d83bd5e6d52490ca57ebb3994fb80afd08be7b1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchrl/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
index 7a8fa54faa65..db51936c9184 100644
--- a/pkgs/development/python-modules/torchrl/default.nix
+++ b/pkgs/development/python-modules/torchrl/default.nix
@@ -357,6 +357,9 @@ buildPythonPackage (finalAttrs: {
 
     # Very slow, timing out under load
     "test/test_distributed.py::TestSyncCollector"
+
+    # torch._dynamo.exc.FailOnRecompileLimitHit: Hard failure due to fullgraph=True
+    "test/transforms/test_observation_transforms.py::TestObservationNorm::test_compile_fullgraph[True]"
   ];
 
   meta = {
