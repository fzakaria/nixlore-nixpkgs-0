From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stim: fix build with pybind11 3.0
Date: Wed, 27 May 2026 09:19:12 +0000
Message-ID: <524749.patch.63e3952d1fe8@nixpkgs.nixlore.dev>
In-Reply-To: <524749@nixpkgs.nixlore.dev>
References: <524749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524749/commits/63e3952d1fe82b793d82dbbb41a7434be7516d80
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f6ce4ceeec8fbd3d5b12b3899568f377048eb905)
---
 pkgs/development/python-modules/stim/default.nix      |  5 +++++
 .../fix-measure-kickback-lambda-return-type.patch     | 11 +++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/python-modules/stim/fix-measure-kickback-lambda-return-type.patch

diff --git a/pkgs/development/python-modules/stim/default.nix b/pkgs/development/python-modules/stim/default.nix
index 8df37c45ac8e..9818c2b3990a 100644
--- a/pkgs/development/python-modules/stim/default.nix
+++ b/pkgs/development/python-modules/stim/default.nix
@@ -32,6 +32,11 @@ buildPythonPackage rec {
     hash = "sha256-Wls7dJkuV/RXnMizwrYOJOKopWEf1r21FKoKHjmpEQ0=";
   };
 
+  patches = [
+    # Fix measure_kickback lambda return type deduction under pybind11 3.0.
+    ./fix-measure-kickback-lambda-return-type.patch
+  ];
+
   postPatch = ''
     # asked to relax this in https://github.com/quantumlib/Stim/issues/623
     substituteInPlace pyproject.toml \
diff --git a/pkgs/development/python-modules/stim/fix-measure-kickback-lambda-return-type.patch b/pkgs/development/python-modules/stim/fix-measure-kickback-lambda-return-type.patch
new file mode 100644
index 000000000000..bf19652bfed3
--- /dev/null
+++ b/pkgs/development/python-modules/stim/fix-measure-kickback-lambda-return-type.patch
@@ -0,0 +1,11 @@
+--- a/src/stim/simulators/tableau_simulator.pybind.cc
++++ b/src/stim/simulators/tableau_simulator.pybind.cc
+@@ -2287,7 +2287,7 @@
+
+     c.def(
+         "measure_kickback",
+-        [](TableauSimulator<MAX_BITWORD_WIDTH> &self, uint32_t target) {
++        [](TableauSimulator<MAX_BITWORD_WIDTH> &self, uint32_t target) -> pybind11::tuple {
+             self.ensure_large_enough_for_qubits(target + 1);
+             auto result = self.measure_kickback_z({target});
+             if (result.second.num_qubits == 0) {
