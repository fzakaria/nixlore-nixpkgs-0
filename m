From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] open-webui: 0.6.41 -> 0.6.42 Diff: https://github.com/open-webui/open-webui/compare/v0.6.41...v0.6.42
Date: Mon, 23 Feb 2026 10:05:58 +0000
Message-ID: <493262.patch.17201624d78e@nixpkgs.nixlore.dev>
In-Reply-To: <493262@nixpkgs.nixlore.dev>
References: <493262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493262/commits/17201624d78ef519cba98118c9619d5642c055b6
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/open-webui/open-webui/blob/v0.6.42/CHANGELOG.md
(cherry picked from commit 1f7e22722daea117462305d40471d05320e607a9)
---
 pkgs/by-name/op/open-webui/langchain-v1.patch | 27 -------------------
 pkgs/by-name/op/open-webui/package.nix        |  9 +++----
 2 files changed, 4 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/op/open-webui/langchain-v1.patch

diff --git a/pkgs/by-name/op/open-webui/langchain-v1.patch b/pkgs/by-name/op/open-webui/langchain-v1.patch
deleted file mode 100644
index dcbd7625f2d4..000000000000
--- a/pkgs/by-name/op/open-webui/langchain-v1.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/backend/open_webui/retrieval/utils.py b/backend/open_webui/retrieval/utils.py
-index da570330b..6ea16e249 100644
---- a/backend/open_webui/retrieval/utils.py
-+++ b/backend/open_webui/retrieval/utils.py
-@@ -10,7 +10,7 @@ import re
- 
- from urllib.parse import quote
- from huggingface_hub import snapshot_download
--from langchain.retrievers import ContextualCompressionRetriever, EnsembleRetriever
-+from langchain_classic.retrievers import ContextualCompressionRetriever, EnsembleRetriever
- from langchain_community.retrievers import BM25Retriever
- from langchain_core.documents import Document
- 
-diff --git a/backend/open_webui/routers/retrieval.py b/backend/open_webui/routers/retrieval.py
-index f8147372f..363bb4706 100644
---- a/backend/open_webui/routers/retrieval.py
-+++ b/backend/open_webui/routers/retrieval.py
-@@ -28,8 +28,7 @@ from pydantic import BaseModel
- import tiktoken
- 
- 
--from langchain.text_splitter import RecursiveCharacterTextSplitter, TokenTextSplitter
--from langchain_text_splitters import MarkdownHeaderTextSplitter
-+from langchain_text_splitters import MarkdownHeaderTextSplitter, RecursiveCharacterTextSplitter, TokenTextSplitter
- from langchain_core.documents import Document
- 
- from open_webui.models.files import FileModel, Files
diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index c863f751f5ea..43755f228634 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -9,13 +9,13 @@
 }:
 let
   pname = "open-webui";
-  version = "0.6.41";
+  version = "0.6.42";
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-webui";
     tag = "v${version}";
-    hash = "sha256-/RpLiTz8WiI2fTJuLcksbB0pa5HOR13ci4G2LjdZu7Y=";
+    hash = "sha256-nUrGF0IcIsU9JLyuyhzNldx948t7sNWWB6cIlBFxX8c=";
   };
 
   frontend = buildNpmPackage rec {
@@ -32,7 +32,7 @@ let
       url = "https://github.com/pyodide/pyodide/releases/download/${pyodideVersion}/pyodide-${pyodideVersion}.tar.bz2";
     };
 
-    npmDepsHash = "sha256-n31+P5QU0XsuyNvipUU2A9f7CE3jKQa8ZAfwFuS3SXg=";
+    npmDepsHash = "sha256-BKQmeMV0NAgWgx9c+wL6GyrJb8agtmInlQidfzlEZZM=";
 
     # See https://github.com/open-webui/open-webui/issues/15880
     npmFlags = [
@@ -75,8 +75,6 @@ python3Packages.buildPythonApplication rec {
 
   build-system = with python3Packages; [ hatchling ];
 
-  patches = [ ./langchain-v1.patch ];
-
   # Not force-including the frontend build directory as frontend is managed by the `frontend` derivation above.
   postPatch = ''
     substituteInPlace pyproject.toml \
@@ -173,6 +171,7 @@ python3Packages.buildPythonApplication rec {
       pypdf
       python-dotenv
       python-jose
+      python-mimeparse
       python-multipart
       python-pptx
       python-socketio
