From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: patch imports for langchain v1
Date: Thu, 20 Nov 2025 19:25:25 +0000
Message-ID: <463538.patch.5ed4406ebbd4@nixpkgs.nixlore.dev>
In-Reply-To: <463538@nixpkgs.nixlore.dev>
References: <463538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463538/commits/5ed4406ebbd444752df36172fbe2f23ccdbb727d
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-webui/langchain-v1.patch | 27 +++++++++++++++++++
 pkgs/by-name/op/open-webui/package.nix        |  3 +++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/op/open-webui/langchain-v1.patch

diff --git a/pkgs/by-name/op/open-webui/langchain-v1.patch b/pkgs/by-name/op/open-webui/langchain-v1.patch
new file mode 100644
index 000000000000..dcbd7625f2d4
--- /dev/null
+++ b/pkgs/by-name/op/open-webui/langchain-v1.patch
@@ -0,0 +1,27 @@
+diff --git a/backend/open_webui/retrieval/utils.py b/backend/open_webui/retrieval/utils.py
+index da570330b..6ea16e249 100644
+--- a/backend/open_webui/retrieval/utils.py
++++ b/backend/open_webui/retrieval/utils.py
+@@ -10,7 +10,7 @@ import re
+ 
+ from urllib.parse import quote
+ from huggingface_hub import snapshot_download
+-from langchain.retrievers import ContextualCompressionRetriever, EnsembleRetriever
++from langchain_classic.retrievers import ContextualCompressionRetriever, EnsembleRetriever
+ from langchain_community.retrievers import BM25Retriever
+ from langchain_core.documents import Document
+ 
+diff --git a/backend/open_webui/routers/retrieval.py b/backend/open_webui/routers/retrieval.py
+index f8147372f..363bb4706 100644
+--- a/backend/open_webui/routers/retrieval.py
++++ b/backend/open_webui/routers/retrieval.py
+@@ -28,8 +28,7 @@ from pydantic import BaseModel
+ import tiktoken
+ 
+ 
+-from langchain.text_splitter import RecursiveCharacterTextSplitter, TokenTextSplitter
+-from langchain_text_splitters import MarkdownHeaderTextSplitter
++from langchain_text_splitters import MarkdownHeaderTextSplitter, RecursiveCharacterTextSplitter, TokenTextSplitter
+ from langchain_core.documents import Document
+ 
+ from open_webui.models.files import FileModel, Files
diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 1fe667061bb5..8b992a7f60a2 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -75,6 +75,8 @@ python3Packages.buildPythonApplication rec {
 
   build-system = with python3Packages; [ hatchling ];
 
+  patches = [ ./langchain-v1.patch ];
+
   # Not force-including the frontend build directory as frontend is managed by the `frontend` derivation above.
   postPatch = ''
     substituteInPlace pyproject.toml \
@@ -128,6 +130,7 @@ python3Packages.buildPythonApplication rec {
       iso-639
       itsdangerous
       langchain
+      langchain-classic
       langchain-community
       langdetect
       ldap3
