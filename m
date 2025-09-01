From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensorflow-gnn: init at 1.0.3
Date: Mon, 01 Sep 2025 21:27:12 +0000
Message-ID: <439339.patch.7314ccc3f25e@nixpkgs.nixlore.dev>
In-Reply-To: <439339@nixpkgs.nixlore.dev>
References: <439339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439339/commits/7314ccc3f25ef5853484e68b246f8d8b094333c6
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-vizier/default.nix  |  90 ++++++++
 .../python-modules/tensorflow-gnn/default.nix | 204 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   6 +
 3 files changed, 300 insertions(+)
 create mode 100644 pkgs/development/python-modules/google-vizier/default.nix
 create mode 100644 pkgs/development/python-modules/tensorflow-gnn/default.nix

diff --git a/pkgs/development/python-modules/google-vizier/default.nix b/pkgs/development/python-modules/google-vizier/default.nix
new file mode 100644
index 000000000000..75c6ef26511c
--- /dev/null
+++ b/pkgs/development/python-modules/google-vizier/default.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  grpcio-tools,
+  attrs,
+  absl-py,
+  numpy,
+  protobuf,
+  portpicker,
+  grpcio,
+  googleapis-common-protos,
+  sqlalchemy,
+  pytestCheckHook,
+}:
+
+let
+  googleapis = fetchFromGitHub {
+    owner = "googleapis";
+    repo = "googleapis";
+    rev = "16b4737e7b870914e0c384b87f0e50ed388aa225";
+    hash = "sha256-HYz0d8gsW75S3TOG7wWjOBLNqn2TNm6AjIkjqYeXNPg=";
+  };
+in
+buildPythonPackage rec {
+  pname = "google-vizier";
+  version = "0.1.24";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "vizier";
+    tag = "v${version}";
+    hash = "sha256-VXlv+XftlftQQNS2pkee6X3NRw0vsQZtpWIM3Rg0Mdk=";
+  };
+
+  postPatch = ''
+    # Patch build_protos.sh to not download googleapis
+    substituteInPlace build_protos.sh \
+      --replace-fail 'wget https://github.com/googleapis/googleapis/archive/master.tar.gz' 'echo "Skipping download"' \
+      --replace-fail 'tar xzf master.tar.gz' 'echo "Skipping extract"' \
+      --replace-fail 'cp -r googleapis-master/google' 'cp -r ${googleapis}/google'
+  '';
+
+  build-system = [
+    setuptools
+    grpcio-tools
+  ];
+
+  dependencies = [
+    attrs
+    absl-py
+    numpy
+    protobuf
+    portpicker
+    grpcio
+    googleapis-common-protos
+    sqlalchemy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # Many tests require additional optional dependencies (jax, tensorflow, pyglove, ray, equinox, etc)
+  # Disable tests that need those for now
+  disabledTestPaths = [
+    "vizier/_src/algorithms"
+    "vizier/_src/benchmarks"
+    "vizier/_src/jax"
+    "vizier/_src/pyglove"
+    "vizier/_src/pythia"
+    "vizier/_src/raytune"
+    "vizier/_src/service" # Service tests require JAX
+    "vizier/pyvizier/converters"
+    "vizier/utils/profiler_test.py" # Requires equinox
+  ];
+
+  pythonImportsCheck = [
+    "vizier"
+  ];
+
+  meta = {
+    description = "Distributed service framework for blackbox optimization";
+    homepage = "https://github.com/google/vizier";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ siraben ];
+  };
+}
diff --git a/pkgs/development/python-modules/tensorflow-gnn/default.nix b/pkgs/development/python-modules/tensorflow-gnn/default.nix
new file mode 100644
index 000000000000..447816aa60ea
--- /dev/null
+++ b/pkgs/development/python-modules/tensorflow-gnn/default.nix
@@ -0,0 +1,204 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchzip,
+  makeWrapper,
+  protobufc,
+  setuptools,
+  apache-beam,
+  tensorflow,
+  tf-keras,
+  numpy,
+  protobuf,
+  pytestCheckHook,
+  mock,
+  pandas,
+  scipy,
+  absl-py,
+  pyyaml,
+  pyarrow,
+  google-vizier,
+  ml-collections,
+  networkx,
+  sortedcontainers,
+}:
+
+let
+  tfVersion = "2.13.0";
+  tensorflowProtoSrc = fetchzip {
+    url = "https://github.com/tensorflow/tensorflow/archive/refs/tags/v${tfVersion}.tar.gz";
+    hash = "sha256-Gw19dlQaBK+l5P843hMGhcFuckx5/tblsn8IfiwkwRc=";
+    stripRoot = false;
+  };
+in
+buildPythonPackage rec {
+  pname = "tensorflow-gnn";
+  version = "1.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tensorflow";
+    repo = "gnn";
+    tag = "v${version}";
+    hash = "sha256-JIYU+Zf0xA/47ptjXjFwx1B9AV08I7M8KIAAthpW5YE=";
+  };
+
+  # The upstream build expects TF_USE_LEGACY_KERAS=1 to be set before importing
+  # the package. Propagate it to build, check, and downstream consumers.
+  env.TF_USE_LEGACY_KERAS = "1";
+
+  nativeBuildInputs = [
+    makeWrapper
+    protobufc
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    apache-beam
+    tensorflow
+    tf-keras
+    numpy
+    protobuf
+    pyarrow
+    google-vizier
+    ml-collections
+    networkx
+    absl-py
+  ];
+
+  postPatch = ''
+    # Skip the Bazel invocation; we pre-generate protos ourselves.
+    python <<'PY'
+    from pathlib import Path
+
+    path = Path("setup.py")
+    text = path.read_text()
+    text = text.replace(
+        "  sub_commands = [\n      ('bazel_build', _build_cc_extensions)] + build.build.sub_commands\n",
+        "  sub_commands = build.build.sub_commands\n",
+    )
+    text = text.replace("    'bazel_build': _BazelBuildCommand,\n", "")
+    path.write_text(text)
+    PY
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    mock
+    pandas
+    scipy
+    pyyaml # Required by apache-beam during tests
+    sortedcontainers # Required by utils_test
+  ];
+
+  postInstall = ''
+    if [ -d "$out/bin" ]; then
+      for prog in "$out"/bin/*; do
+        [ -f "$prog" ] || continue
+        wrapProgram "$prog" \
+          --set TF_USE_LEGACY_KERAS 1
+      done
+    fi
+  '';
+
+  postFixup = ''
+    mkdir -p "$out"/nix-support
+    cat > "$out"/nix-support/setup-hook <<'EOF'
+    export TF_USE_LEGACY_KERAS=1
+    EOF
+  '';
+
+  preBuild = ''
+    runHook preGenerateProtos
+    proto_includes=(--proto_path=. --proto_path=${tensorflowProtoSrc}/tensorflow-${tfVersion})
+    for proto in \
+      tensorflow_gnn/experimental/sampler/proto/eval_dag.proto \
+      tensorflow_gnn/proto/graph_schema.proto \
+      tensorflow_gnn/proto/examples.proto \
+      tensorflow_gnn/sampler/sampling_spec.proto \
+      tensorflow_gnn/sampler/unsupported/subgraph.proto \
+      tensorflow_gnn/tools/sampled_stats.proto
+    do
+      protoc "''${proto_includes[@]}" --python_out=. "$proto"
+    done
+    runHook postGenerateProtos
+  '';
+
+  pythonImportsCheck = [
+    "tensorflow_gnn"
+    "tensorflow_gnn.graph"
+    "tensorflow_gnn.keras"
+    "tensorflow_gnn.models"
+    "tensorflow_gnn.sampler"
+    "tensorflow_gnn.experimental"
+    "tensorflow_gnn.proto"
+    "tensorflow_gnn.runner"
+  ];
+
+  pytestFlagsArray = [
+    "-v"
+    "--tb=short"
+    "."
+  ];
+
+  preCheck = ''
+    # Ensure absl.flags is considered parsed so absltest helpers work under pytest.
+    cat > conftest.py <<'EOF'
+    import sys
+    from absl import flags
+
+    if not flags.FLAGS.is_parsed():
+        flags.FLAGS(sys.argv[:1])
+    EOF
+  '';
+
+  disabledTests = [
+    # Fail with newer numpy: "only 0-dimensional arrays can be converted to Python scalars".
+    "test_three_components"
+    "test_two_node_sets"
+    "test_triples_from_array"
+  ];
+
+  disabledTestPaths = [
+    "tensorflow_gnn/experimental/sampler/custom_ops_test.py" # Requires Bazel-built custom ops.
+    "tensorflow_gnn/api_def/api_symbols_test.py" # Namespace package import assumptions.
+    "tensorflow_gnn/models/**/hparams_vizier_test.py" # Requires Vizier service stack + JAX.
+    "tensorflow_gnn/experimental/datasets/pyg_adapter_test.py" # Requires torch_geometric.
+    "tensorflow_gnn/experimental/sampler/beam/unigraph_utils_test.py" # apache-beam pickling issues.
+    "tensorflow_gnn/experimental/sampler/beam/*_test.py"
+    "tensorflow_gnn/experimental/sampler/subgraph_pipeline_test.py"
+    "tensorflow_gnn/sampler/unsupported/sampling_lib_test.py"
+    "tensorflow_gnn/models/contrastive_losses/distribute_test.py"
+    "tensorflow_gnn/runner/distribute_test.py"
+    "tensorflow_gnn/runner/utils/attribution_test.py"
+    "tensorflow_gnn/graph/preprocessing_common_test.py"
+    "tensorflow_gnn/tools/print_training_data_test.py"
+    "tensorflow_gnn/tools/sampled_stats_test.py"
+    "tensorflow_gnn/runner/orchestration_test.py"
+    "tensorflow_gnn/experimental/sampler/beam/edge_samplers_test.py" # Relies on TF I/O pickling support not available in sandbox.
+    "tensorflow_gnn/experimental/sampler/beam/executor_lib_test.py" # Fails serializing tf.function signatures under pytest.
+    "tensorflow_gnn/tools/generate_training_data_test.py" # Needs example schema artifacts not shipped in wheel.
+    "tensorflow_gnn/models/hgt/layers_test.py::HgtTest::test_hgtconv_saving_NoneInitializerRestoredKeras"
+    "tensorflow_gnn/models/hgt/layers_test.py::HgtTest::test_hgtconv_saving_ObjInitializerRestoredKeras"
+    "tensorflow_gnn/models/hgt/layers_test.py::HgtTest::test_hgtconv_saving_StrInitializerRestoredKeras"
+    "tensorflow_gnn/models/multi_head_attention/layers_test.py::MultiHeadAttentionMPNNTFLiteTest::testBasicAllOps"
+    "tensorflow_gnn/models/multi_head_attention/layers_test.py::MultiHeadAttentionMPNNTFLiteTest::testBasicSimplest"
+    "tensorflow_gnn/models/multi_head_attention/layers_test.py::MultiHeadAttentionMPNNTFLiteTest::testBasicTransformedKeys"
+    "tensorflow_gnn/models/vanilla_mpnn/layers_test.py::VanillaMPNNTFLiteTest::testBasicWithLayerNorm"
+    "tensorflow_gnn/models/vanilla_mpnn/layers_test.py::VanillaMPNNTFLiteTest::testBasicWithoutLayerNorm"
+    "tensorflow_gnn/runner/tasks/link_prediction_test.py::LinkPredictionTest::test_predict_on_hadamard_product_link_prediction"
+    "tensorflow_gnn/runner/utils/model_export_test.py::ModelExportTests::test_simple_graph_piece"
+  ];
+
+  meta = {
+    description = "Library to build Graph Neural Networks on the TensorFlow platform";
+    homepage = "https://github.com/tensorflow/gnn";
+    changelog = "https://github.com/tensorflow/gnn/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ siraben ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2602606f955b..09988664ed56 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6569,6 +6569,8 @@ self: super: with self; {
 
   google-search-results = callPackage ../development/python-modules/google-search-results { };
 
+  google-vizier = callPackage ../development/python-modules/google-vizier { };
+
   googleapis-common-protos = callPackage ../development/python-modules/googleapis-common-protos { };
 
   googlemaps = callPackage ../development/python-modules/googlemaps { };
@@ -19189,6 +19191,10 @@ self: super: with self; {
     callPackage ../development/python-modules/tensorflow-estimator/bin.nix
       { };
 
+  tensorflow-gnn = callPackage ../development/python-modules/tensorflow-gnn {
+    protobufc = pkgs.protobuf;
+  };
+
   tensorflow-metadata = callPackage ../development/python-modules/tensorflow-metadata { };
 
   tensorflow-probability = callPackage ../development/python-modules/tensorflow-probability { };
