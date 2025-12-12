From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: 1.3.5 -> 1.3.6
Date: Fri, 12 Dec 2025 03:17:51 +0000
Message-ID: <469975.c3644731576@nixpkgs.nixlore.dev>
In-Reply-To: <469975@nixpkgs.nixlore.dev>
References: <469975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469975#issuecomment-3644731576
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469975`
Commit: `6fe77e96ba97a0642304f3788cadbaa7e6bcfc7d`

---
### `x86_64-linux`

  :x: 28 packages failed to build:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- open-webui
- open-webui.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- seagoat
- seagoat.dist

---

Error logs: `x86_64-linux`

python312Packages.chromadb
<pre>  /nix/var/nix/builds/nix-build-python3.12-chromadb-1.3.6.drv-0/b/source/chromadb/test/utils/test_embedding_function_schemas.py:362: DeprecationWarning: Bm25EmbeddingFunction is deprecated. Please use ChromaBm25EmbeddingFunction instead.
    return ef_class(model_name=&quot;test-model&quot;)

chromadb/test/configurations/test_collection_configuration.py::test_legacy_embedding_function[rust_sqlite_ephemeral]
chromadb/test/configurations/test_collection_configuration.py::test_legacy_embedding_function[rust_sqlite_persistent]
  /nix/var/nix/builds/nix-build-python3.12-chromadb-1.3.6.drv-0/b/source/chromadb/test/configurations/test_collection_configuration.py:108: DeprecationWarning: legacy embedding function config
    config = load_collection_configuration_from_json(coll._model.configuration_json)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED chromadb/test/utils/test_embedding_function_schemas.py::TestEmbeddingFunctionSchemas::test_embedding_function_config_roundtrip[simple_ef] - AssertionError: Configs don&#x27;t match after recreation for simple_ef
assert &lt;MagicMock na...727821456000&#x27;&gt; == {&#x27;dim&#x27;: &lt;Magi...33900358720&#x27;&gt;}

  Full diff:
  + &lt;MagicMock name=&#x27;mock.get_config()&#x27; id=&#x27;140727821456000&#x27;&gt;
  - {
  -     &#x27;dim&#x27;: &lt;MagicMock name=&#x27;mock.get_config().__getitem__()&#x27; id=&#x27;140733900358720&#x27;&gt;,
  - }
ERROR chromadb/test/property/test_schema.py
= 1 failed, 562 passed, 37 skipped, 2 xpassed, 3470 warnings, 1 error in 119.21s (0:01:59) =</pre>

python313Packages.chromadb
<pre>
chromadb/test/configurations/test_collection_configuration.py::test_legacy_embedding_function[rust_sqlite_ephemeral]
chromadb/test/configurations/test_collection_configuration.py::test_legacy_embedding_function[rust_sqlite_persistent]
  /nix/var/nix/builds/nix-build-python3.13-chromadb-1.3.6.drv-0/b/source/chromadb/test/configurations/test_collection_configuration.py:108: DeprecationWarning: legacy embedding function config
    config = load_collection_configuration_from_json(coll._model.configuration_json)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED chromadb/test/utils/test_embedding_function_schemas.py::TestEmbeddingFunctionSchemas::test_embedding_function_config_roundtrip[simple_ef] - AssertionError: Configs don&#x27;t match after recreation for simple_ef
assert &lt;MagicMock na...733896822464&#x27;&gt; == {&#x27;dim&#x27;: &lt;Magi...33896826832&#x27;&gt;}

  Full diff:
  - {
  -     &#x27;dim&#x27;: &lt;MagicMock name=&#x27;mock.get_config().__getitem__()&#x27; id=&#x27;140733896826832&#x27;&gt;,
  ? -----------                                  --------------                  ^^^  -
  + &lt;MagicMock name=&#x27;mock.get_config()&#x27; id=&#x27;140733896822464&#x27;&gt;
  ?                                                    ++ ^
  - }
ERROR chromadb/test/property/test_schema.py
= 1 failed, 560 passed, 39 skipped, 2 xpassed, 3470 warnings, 1 error in 110.75s (0:01:50) =</pre>
