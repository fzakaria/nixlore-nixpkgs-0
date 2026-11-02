From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.kserve: fix vllm 0.33.0 compat
Date: Mon, 02 Nov 2026 10:07:00 +0000
Message-ID: <582172.patch.e1e5d6b918eb@nixpkgs.nixlore.dev>
In-Reply-To: <582172@nixpkgs.nixlore.dev>
References: <582172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582172/commits/e1e5d6b918eb17f0332f22d1c6d4bc55566bdbde
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kserve/default.nix            |  1 +
 .../python-modules/kserve/vllm-compat.patch      | 16 ++++++++++++++--
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kserve/default.nix b/pkgs/development/python-modules/kserve/default.nix
index b3a8c5a1467d..540f206704f7 100644
--- a/pkgs/development/python-modules/kserve/default.nix
+++ b/pkgs/development/python-modules/kserve/default.nix
@@ -76,6 +76,7 @@ buildPythonPackage (finalAttrs: {
   patches = [
     # vllm 0.29.0 removed vllm.entrypoints.openai.engine.protocol
     # vllm 0.32.0 moved vllm.entrypoints.chat_utils to vllm.renderers.chat_utils
+    # vllm 0.33.0 no longer re-exports some openai types from vllm.renderers.chat_utils
     ./vllm-compat.patch
   ];
 
diff --git a/pkgs/development/python-modules/kserve/vllm-compat.patch b/pkgs/development/python-modules/kserve/vllm-compat.patch
index e440d3a6a879..cb266c8cd3e1 100644
--- a/pkgs/development/python-modules/kserve/vllm-compat.patch
+++ b/pkgs/development/python-modules/kserve/vllm-compat.patch
@@ -1,5 +1,5 @@
 diff --git a/kserve/protocol/rest/openai/types/__init__.py b/kserve/protocol/rest/openai/types/__init__.py
-index d70e258..b159675 100644
+index d70e258..f1313dd 100644
 --- a/kserve/protocol/rest/openai/types/__init__.py
 +++ b/kserve/protocol/rest/openai/types/__init__.py
 @@ -31,8 +31,8 @@ from vllm.entrypoints.openai.completion.protocol import (
@@ -13,7 +13,7 @@ index d70e258..b159675 100644
      UsageInfo,
      ModelCard as Model,
      ModelList,
-@@ -47,7 +47,7 @@ from vllm.entrypoints.pooling.scoring.protocol import (
+@@ -47,15 +47,17 @@ from vllm.entrypoints.pooling.scoring.protocol import (
      RerankRequest,
      RerankResponse as Rerank,
  )
@@ -22,3 +22,15 @@ index d70e258..b159675 100644
      ChatCompletionContentPartParam,
      CustomChatCompletionMessageParam,
      ChatCompletionMessageParam,
+-    ChatCompletionToolMessageParam,
+     ChatCompletionContentPartTextParam,
+-    ChatCompletionAssistantMessageParam,
+     ConversationMessage,
+ )
++from openai.types.chat import (
++    ChatCompletionAssistantMessageParam,
++    ChatCompletionToolMessageParam,
++)
+ 
+ from typing import Optional
+ from pydantic import BaseModel, Field
