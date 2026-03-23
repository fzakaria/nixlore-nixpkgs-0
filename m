From: =?utf-8?q?Erkin_G=C3=B6ksu?= <erkingoksuu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxruntime: fix build on darwin with protobuf 34
Date: Mon, 23 Mar 2026 14:56:24 +0000
Message-ID: <502672.patch.ea0e3bfb0d93@nixpkgs.nixlore.dev>
In-Reply-To: <502672@nixpkgs.nixlore.dev>
References: <502672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502672/commits/ea0e3bfb0d93d8e7dedb3d7f6cbd5a38fd4630bd
X-GitHub-Login: erkingoksuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually with commit 512658d the protobuf34-nodiscard.patch was added. Howecer, for darwin
although there is patch build still going to fail because several test files
ignored the return values.

in that commit i update protobuf34-nodiscard.patch to include missing checks in:
- graph_test.cc
- inference_session_test.cc
- compare_provider_test_utils.cc
---
 .../on/onnxruntime/protobuf34-nodiscard.patch | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/pkgs/by-name/on/onnxruntime/protobuf34-nodiscard.patch b/pkgs/by-name/on/onnxruntime/protobuf34-nodiscard.patch
index 874a819bf06c..e7cc96fad245 100644
--- a/pkgs/by-name/on/onnxruntime/protobuf34-nodiscard.patch
+++ b/pkgs/by-name/on/onnxruntime/protobuf34-nodiscard.patch
@@ -99,3 +99,45 @@ index 538f600404..111692d4ca 100644
  
    auto run_model = [&](TransformerLevel level, std::vector<OrtValue>& fetches) {
      SessionOptions session_options;
+diff --git a/onnxruntime/test/ir/graph_test.cc b/onnxruntime/test/ir/graph_test.cc
+index 47a3e87..d3e8e12 100644
+--- a/onnxruntime/test/ir/graph_test.cc
++++ b/onnxruntime/test/ir/graph_test.cc
+@@ -1247,1 +1247,1 @@
+-  model.ToProto().SerializeToString(&s1);
++  ASSERT_TRUE(model.ToProto().SerializeToString(&s1));
+@@ -1316,1 +1316,1 @@
+-  model.ToProto().SerializeToString(&s1);
++  ASSERT_TRUE(model.ToProto().SerializeToString(&s1));
+@@ -1345,1 +1345,1 @@
+-    model_proto.SerializeToString(&s1);
++    ASSERT_TRUE(model_proto.SerializeToString(&s1));
+@@ -1943,1 +1943,1 @@
+-    model_proto.SerializeToString(&s1);
++    ASSERT_TRUE(model_proto.SerializeToString(&s1));
+diff --git a/onnxruntime/test/framework/inference_session_test.cc b/onnxruntime/test/framework/inference_session_test.cc
+index 4566782..8991234 100644
+--- a/onnxruntime/test/framework/inference_session_test.cc
++++ b/onnxruntime/test/framework/inference_session_test.cc
+@@ -1080,1 +1080,1 @@
+-  p_model->ToProto().SerializeToString(&s1);
++  ASSERT_TRUE(p_model->ToProto().SerializeToString(&s1));
+@@ -1113,1 +1113,1 @@
+-  p_model->ToProto().SerializeToString(&s1);
++  ASSERT_TRUE(p_model->ToProto().SerializeToString(&s1));
+diff --git a/onnxruntime/test/providers/compare_provider_test_utils.cc b/onnxruntime/test/providers/compare_provider_test_utils.cc
+index 5678912..6789012 100644
+--- a/onnxruntime/test/providers/compare_provider_test_utils.cc
++++ b/onnxruntime/test/providers/compare_provider_test_utils.cc
+@@ -85,1 +85,1 @@ void CompareProviderTestUtils::Run(const Model& model,
+-  model.ToProto().SerializeToString(&s1);
++  ASSERT_TRUE(model.ToProto().SerializeToString(&s1));
+@@ -106,1 +106,1 @@ void CompareProviderTestUtils::Run(const Model& model,
+-  tp_model.ToProto().SerializeToString(&s2);
++  ASSERT_TRUE(tp_model.ToProto().SerializeToString(&s2));
+@@ -161,1 +161,1 @@ void CompareProviderTestUtils::Run(const Model& model,
+-  model.ToProto().SerializeToString(&s1);
++  ASSERT_TRUE(model.ToProto().SerializeToString(&s1));
+@@ -183,1 +183,1 @@ void CompareProviderTestUtils::Run(const Model& model,
+-    tp_model.ToProto().SerializeToString(&s2);
++    ASSERT_TRUE(tp_model.ToProto().SerializeToString(&s2));
