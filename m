From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.kserve: update patch to fix build
Date: Sat, 24 Oct 2026 16:46:35 +0000
Message-ID: <578379.patch.3ea497ae24da@nixpkgs.nixlore.dev>
In-Reply-To: <578379@nixpkgs.nixlore.dev>
References: <578379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578379/commits/3ea497ae24da0798cb34d4e82621efa5692d15b7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kserve/default.nix         |  3 ++-
 .../kserve/vllm-0.29-compat.patch             | 15 ------------
 .../python-modules/kserve/vllm-compat.patch   | 24 +++++++++++++++++++
 3 files changed, 26 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/development/python-modules/kserve/vllm-0.29-compat.patch
 create mode 100644 pkgs/development/python-modules/kserve/vllm-compat.patch

diff --git a/pkgs/development/python-modules/kserve/default.nix b/pkgs/development/python-modules/kserve/default.nix
index 663a00783d66..b3a8c5a1467d 100644
--- a/pkgs/development/python-modules/kserve/default.nix
+++ b/pkgs/development/python-modules/kserve/default.nix
@@ -75,7 +75,8 @@ buildPythonPackage (finalAttrs: {
 
   patches = [
     # vllm 0.29.0 removed vllm.entrypoints.openai.engine.protocol
-    ./vllm-0.29-compat.patch
+    # vllm 0.32.0 moved vllm.entrypoints.chat_utils to vllm.renderers.chat_utils
+    ./vllm-compat.patch
   ];
 
   build-system = [
diff --git a/pkgs/development/python-modules/kserve/vllm-0.29-compat.patch b/pkgs/development/python-modules/kserve/vllm-0.29-compat.patch
deleted file mode 100644
index e7ab9e1125c1..000000000000
--- a/pkgs/development/python-modules/kserve/vllm-0.29-compat.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/kserve/protocol/rest/openai/types/__init__.py b/kserve/protocol/rest/openai/types/__init__.py
-index d70e258..811aa95 100644
---- a/kserve/protocol/rest/openai/types/__init__.py
-+++ b/kserve/protocol/rest/openai/types/__init__.py
-@@ -31,8 +31,8 @@ from vllm.entrypoints.openai.completion.protocol import (
-     CompletionRequest,
-     CompletionResponse as Completion,
- )
--from vllm.entrypoints.openai.engine.protocol import (
--    DeltaMessage as ChoiceDelta,
-+from vllm.entrypoints.generate.base.protocol import DeltaMessage as ChoiceDelta
-+from vllm.entrypoints.serve.engine.protocol import (
-     UsageInfo,
-     ModelCard as Model,
-     ModelList,
diff --git a/pkgs/development/python-modules/kserve/vllm-compat.patch b/pkgs/development/python-modules/kserve/vllm-compat.patch
new file mode 100644
index 000000000000..e440d3a6a879
--- /dev/null
+++ b/pkgs/development/python-modules/kserve/vllm-compat.patch
@@ -0,0 +1,24 @@
+diff --git a/kserve/protocol/rest/openai/types/__init__.py b/kserve/protocol/rest/openai/types/__init__.py
+index d70e258..b159675 100644
+--- a/kserve/protocol/rest/openai/types/__init__.py
++++ b/kserve/protocol/rest/openai/types/__init__.py
+@@ -31,8 +31,8 @@ from vllm.entrypoints.openai.completion.protocol import (
+     CompletionRequest,
+     CompletionResponse as Completion,
+ )
+-from vllm.entrypoints.openai.engine.protocol import (
+-    DeltaMessage as ChoiceDelta,
++from vllm.entrypoints.generate.base.protocol import DeltaMessage as ChoiceDelta
++from vllm.entrypoints.serve.engine.protocol import (
+     UsageInfo,
+     ModelCard as Model,
+     ModelList,
+@@ -47,7 +47,7 @@ from vllm.entrypoints.pooling.scoring.protocol import (
+     RerankRequest,
+     RerankResponse as Rerank,
+ )
+-from vllm.entrypoints.chat_utils import (
++from vllm.renderers.chat_utils import (
+     ChatCompletionContentPartParam,
+     CustomChatCompletionMessageParam,
+     ChatCompletionMessageParam,
