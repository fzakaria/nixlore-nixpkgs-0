From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyiceberg: 0.9.1 -> 0.10.0
Date: Thu, 11 Sep 2025 23:12:02 +0000
Message-ID: <442181.c3282924163@nixpkgs.nixlore.dev>
In-Reply-To: <442181@nixpkgs.nixlore.dev>
References: <442181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442181#issuecomment-3282924163
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.pyiceberg
- python312Packages.pyiceberg.dist
- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist

  :white_check_mark: 8 packages built:

- python312Packages.pyiceberg-core
- python312Packages.pyiceberg-core.dist
- python312Packages.pyroaring
- python312Packages.pyroaring.dist
- python313Packages.pyiceberg-core
- python313Packages.pyiceberg-core.dist
- python313Packages.pyroaring
- python313Packages.pyroaring.dist

---

Error logs: `aarch64-darwin`

python312Packages.pyiceberg
<pre>    from pyarrow.fs import GcsFileSystem
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

name = &#x27;GcsFileSystem&#x27;

    def __getattr__(name):
        if name in _not_imported:
&gt;           raise ImportError(
                &quot;The pyarrow installation is not built with support for &quot;
                &quot;&#x27;{0}&#x27;&quot;.format(name)
            )
E           ImportError: The pyarrow installation is not built with support for &#x27;GcsFileSystem&#x27;

/nix/store/0jzcai263ml23yjnm1ac35pv2xl6w1x6-python3.12-pyarrow-20.0.0/lib/python3.12/site-packages/pyarrow/fs.py:75: ImportError
------------------------------ Captured log setup ------------------------------
INFO     werkzeug:_internal.py:97 127.0.0.1 - - [11/Sep/2025 22:49:25] &quot;PUT /test_bucket HTTP/1.1&quot; 200 -
=========================== short test summary info ============================
FAILED tests/catalog/test_bigquery_metastore.py::test_create_table_with_database_location - ImportError: The pyarrow installation is not built with support for &#x27;GcsFil...
FAILED tests/catalog/test_bigquery_metastore.py::test_drop_table_with_database_location - ImportError: The pyarrow installation is not built with support for &#x27;GcsFil...
===== 2 failed, 2974 passed, 4 skipped, 96 deselected in 79.55s (0:01:19) ======</pre>

python313Packages.pyiceberg
<pre>ERROR tests/catalog/test_glue.py::test_drop_namespace - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_drop_non_empty_namespace - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_drop_namespace_that_contains_non_iceberg_tables - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_drop_non_exist_namespace - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_load_namespace_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_load_non_exist_namespace_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_update_namespace_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_load_empty_namespace_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_load_default_namespace_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_update_namespace_properties_overlap_update_removal - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_commit_table_update_schema - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_commit_table_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_commit_append_table_snapshot_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_commit_overwrite_table_snapshot_properties - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_create_table_transaction[1] - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_create_table_transaction[2] - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_table_exists - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_register_table_with_given_location - OSError: [Errno 48] Address already in use
ERROR tests/catalog/test_glue.py::test_glue_endpoint_override - OSError: [Errno 48] Address already in use
===== 2 failed, 2888 passed, 4 skipped, 98 deselected, 84 errors in 33.84s =====</pre>
