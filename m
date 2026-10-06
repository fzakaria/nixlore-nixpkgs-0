From: "chemonke" <chemonke@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.qiskit-finance: unbreak, add maintainer, replace rec with finalAttrs
Date: Tue, 06 Oct 2026 23:23:50 +0000
Message-ID: <571099.patch.97fa5ffb2d15@nixpkgs.nixlore.dev>
In-Reply-To: <571099@nixpkgs.nixlore.dev>
References: <571099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571099/commits/97fa5ffb2d159785790018213cf99375e30877d1
X-GitHub-Login: chemonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qiskit-finance/default.nix | 66 +++++++------
 .../qiskit-finance/qiskit-v2-primitives.patch | 95 +++++++++++++++++++
 2 files changed, 134 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/development/python-modules/qiskit-finance/qiskit-v2-primitives.patch

diff --git a/pkgs/development/python-modules/qiskit-finance/default.nix b/pkgs/development/python-modules/qiskit-finance/default.nix
index 407a84ff2134..db1d2f8fc2a1 100644
--- a/pkgs/development/python-modules/qiskit-finance/default.nix
+++ b/pkgs/development/python-modules/qiskit-finance/default.nix
@@ -3,28 +3,31 @@
   buildPythonPackage,
   fetchFromGitHub,
 
-  # build-system
+  # build
   setuptools,
 
-  # Python Inputs
-  fastdtw,
-  numpy,
-  pandas,
-  psutil,
+  # runtime dependencies
   qiskit,
+  qiskit-algorithms,
   qiskit-optimization,
-  scikit-learn,
   scipy,
-  quandl,
+  numpy,
+  psutil,
+  fastdtw,
+  pandas,
+  nasdaq-data-link,
   yfinance,
-  # Check Inputs
+  certifi,
+  urllib3,
+
+  # test dependencies
   pytestCheckHook,
   ddt,
   pytest-timeout,
   qiskit-aer,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "qiskit-finance";
   version = "0.4.1";
   pyproject = true;
@@ -32,27 +35,32 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "qiskit";
     repo = "qiskit-finance";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-zYhYhojCzlENzgYSenwewjeVHUBX2X6eQbbzc9znBsk=";
   };
 
-  postPatch = ''
-    substituteInPlace requirements.txt --replace "pandas<1.4.0" "pandas"
-  '';
+  patches = [
+    # Backport upstream's test and README migration to V2 primitives for Qiskit >= 2.0.
+    # https://github.com/qiskit-community/qiskit-finance/pull/353
+    # Commit: ae42cb8db871c0becf3572551cd4f4903861828b
+    ./qiskit-v2-primitives.patch
+  ];
 
   nativeBuildInputs = [ setuptools ];
 
-  propagatedBuildInputs = [
-    fastdtw
-    numpy
-    pandas
-    psutil
+  dependencies = [
     qiskit
+    qiskit-algorithms
     qiskit-optimization
-    quandl
-    scikit-learn
     scipy
+    numpy
+    psutil
+    fastdtw
+    pandas
+    nasdaq-data-link
     yfinance
+    certifi
+    urllib3
   ];
 
   nativeCheckInputs = [
@@ -62,7 +70,10 @@ buildPythonPackage rec {
     qiskit-aer
   ];
 
-  pythonImportsCheck = [ "qiskit_finance" ];
+  pythonImportsCheck = [
+    "qiskit_finance"
+    "qiskit_finance.data_providers"
+  ];
   disabledTests = [
     # Fail due to approximation error, ~1-2%
     "test_application"
@@ -71,17 +82,18 @@ buildPythonPackage rec {
     "test_exchangedata"
     "test_yahoo"
     "test_wikipedia"
+
+    # Test fails due to non-determinism/no seed set
+    "test_readme_sample"
   ];
   pytestFlags = [ "--durations=10" ];
 
   meta = {
-    # broken because it depends on qiskit-algorithms which is not yet packaged in nixpkgs
-    broken = true;
     description = "Software for developing quantum computing programs";
     homepage = "https://qiskit.org";
-    downloadPage = "https://github.com/QISKit/qiskit-optimization/releases";
+    downloadPage = "https://github.com/qiskit-community/qiskit-finance/releases";
     changelog = "https://qiskit.org/documentation/release_notes.html";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ chemonke ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/qiskit-finance/qiskit-v2-primitives.patch b/pkgs/development/python-modules/qiskit-finance/qiskit-v2-primitives.patch
new file mode 100644
index 000000000000..dd1105538513
--- /dev/null
+++ b/pkgs/development/python-modules/qiskit-finance/qiskit-v2-primitives.patch
@@ -0,0 +1,95 @@
+--- a/README.md
++++ b/README.md
+@@ -33,7 +33,7 @@
+ 
+ ```python
+ import numpy as np
+-from qiskit.primitives import Sampler
++from qiskit.primitives import StatevectorSampler as Sampler
+ from qiskit_algorithms import AmplitudeEstimation
+ from qiskit_finance.circuit.library import NormalDistribution
+ from qiskit_finance.applications import FixedIncomePricing
+--- a/test/circuit/test_european_call_delta_objective.py
++++ b/test/circuit/test_european_call_delta_objective.py
+@@ -1,6 +1,6 @@
+ # This code is part of a Qiskit project.
+ #
+-# (C) Copyright IBM 2020, 2023.
++# (C) Copyright IBM 2020, 2025.
+ #
+ # This code is licensed under the Apache License, Version 2.0. You may
+ # obtain a copy of this license in the LICENSE.txt file in the root directory
+@@ -18,7 +18,7 @@
+ import numpy as np
+ from qiskit.circuit.library import IntegerComparator
+ from qiskit.quantum_info import Operator
+-from qiskit.primitives import Sampler
++from qiskit.primitives import StatevectorSampler as Sampler
+ from qiskit_algorithms import IterativeAmplitudeEstimation, EstimationProblem
+ from qiskit_finance.circuit.library import LogNormalDistribution
+ from qiskit_finance.circuit.library.payoff_functions import EuropeanCallDeltaObjective
+@@ -91,7 +91,7 @@
+             post_processing=european_call_delta.post_processing,
+         )
+ 
+-        sampler = Sampler(options={"shots": 1024, "seed": 12})
++        sampler = Sampler(seed=12, default_shots=1024)
+         iae = IterativeAmplitudeEstimation(epsilon_target=0.01, alpha=0.05, sampler=sampler)
+         result = iae.estimate(problem)
+         self.assertAlmostEqual(result.estimation_processed, 0.8088153392162598)
+--- a/test/circuit/test_european_call_pricing_objective.py
++++ b/test/circuit/test_european_call_pricing_objective.py
+@@ -1,6 +1,6 @@
+ # This code is part of a Qiskit project.
+ #
+-# (C) Copyright IBM 2020, 2023.
++# (C) Copyright IBM 2020, 2025.
+ #
+ # This code is licensed under the Apache License, Version 2.0. You may
+ # obtain a copy of this license in the LICENSE.txt file in the root directory
+@@ -18,7 +18,7 @@
+ import numpy as np
+ from qiskit.circuit.library import LinearAmplitudeFunction, TwoLocal
+ from qiskit.quantum_info import Operator
+-from qiskit.primitives import Sampler
++from qiskit.primitives import StatevectorSampler as Sampler
+ from qiskit_algorithms import IterativeAmplitudeEstimation, EstimationProblem
+ from qiskit_finance.circuit.library import EuropeanCallPricingObjective, NormalDistribution
+ 
+@@ -95,7 +95,7 @@
+             post_processing=european_call.post_processing,
+         )
+ 
+-        sampler = Sampler(options={"shots": 1024, "seed": 12})
++        sampler = Sampler(seed=12, default_shots=1024)
+         iae = IterativeAmplitudeEstimation(epsilon_target=0.01, alpha=0.05, sampler=sampler)
+         result = iae.estimate(problem)
+         self.assertAlmostEqual(result.estimation_processed, 1.0341976859652098)
+--- a/test/circuit/test_fixed_income_pricing_objective.py
++++ b/test/circuit/test_fixed_income_pricing_objective.py
+@@ -1,6 +1,6 @@
+ # This code is part of a Qiskit project.
+ #
+-# (C) Copyright IBM 2020, 2023.
++# (C) Copyright IBM 2020, 2025.
+ #
+ # This code is licensed under the Apache License, Version 2.0. You may
+ # obtain a copy of this license in the LICENSE.txt file in the root directory
+@@ -19,7 +19,7 @@
+ 
+ from qiskit import QuantumCircuit
+ from qiskit.quantum_info import Operator
+-from qiskit.primitives import Sampler
++from qiskit.primitives import StatevectorSampler as Sampler
+ from qiskit_algorithms import IterativeAmplitudeEstimation, EstimationProblem
+ from qiskit_finance.circuit.library import NormalDistribution
+ from qiskit_finance.circuit.library.payoff_functions import FixedIncomePricingObjective
+@@ -86,7 +86,7 @@
+             post_processing=fixed_income.post_processing,
+         )
+ 
+-        sampler = Sampler(options={"shots": 1024, "seed": 12})
++        sampler = Sampler(seed=12, default_shots=1024)
+         iae = IterativeAmplitudeEstimation(epsilon_target=0.01, alpha=0.05, sampler=sampler)
+         result = iae.estimate(problem)
+ 
