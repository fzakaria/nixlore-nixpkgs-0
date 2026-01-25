From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update AWS packages
Date: Sun, 25 Jan 2026 23:20:28 +0000
Message-ID: <483789.c3797390451@nixpkgs.nixlore.dev>
In-Reply-To: <483789@nixpkgs.nixlore.dev>
References: <483789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483789#issuecomment-3797390451
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build of `python313Packages.pyiceberg` is already failing on master.

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist

  :white_check_mark: 50 packages built:

- aws-encryption-sdk-cli
- aws-encryption-sdk-cli.dist
- browsr
- browsr.dist
- datatrove
- datatrove.dist
- dvc-with-remotes
- dvc-with-remotes.dist
- instawow
- instawow.dist
- mcp-nixos
- mcp-nixos.dist
- ome_zarr (python313Packages.ome-zarr)
- ome_zarr.dist (python313Packages.ome-zarr.dist)
- oterm
- oterm.dist
- python313Packages.aioboto3
- python313Packages.aioboto3.dist
- python313Packages.aiohttp-client-cache
- python313Packages.aiohttp-client-cache.dist
- python313Packages.dvc-s3
- python313Packages.dvc-s3.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.karton-asciimagic
- python313Packages.karton-asciimagic.dist
- python313Packages.karton-autoit-ripper
- python313Packages.karton-autoit-ripper.dist
- python313Packages.karton-classifier
- python313Packages.karton-classifier.dist
- python313Packages.karton-config-extractor
- python313Packages.karton-config-extractor.dist
- python313Packages.karton-core
- python313Packages.karton-core.dist
- python313Packages.karton-dashboard
- python313Packages.karton-dashboard.dist
- python313Packages.karton-mwdb-reporter
- python313Packages.karton-mwdb-reporter.dist
- python313Packages.karton-yaramatcher
- python313Packages.karton-yaramatcher.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.pins
- python313Packages.pins.dist
- python313Packages.py-key-value-aio
- python313Packages.py-key-value-aio.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist
- python313Packages.s3fs
- python313Packages.s3fs.dist

---

Error logs: `x86_64-linux`

python313Packages.pyiceberg
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/integration -k not\ \(test_token_200\)\ and\ not\ \(test_token_200_without_optional_fields\)\ and\ not\ \(test_token_with_default_scope\)\ and\ not\ \(test_token_with_optional_oauth_params\)\ and\ not\ \(test_token_with_custom_scope\)\ and\ not\ \(test_datafusion_register_pyiceberg_tabl\)\ and\ not\ \(test_create_hive_client_with_kerberos\)\ and\ not\ \(test_create_hive_client_with_kerberos_using_context_manager\)\ and\ not\ \(test_checking_if_a_file_exists\)\ and\ not\ \(test_closing_a_file\)\ and\ not\ \(test_fsspec_file_tell\)\ and\ not\ \(test_fsspec_getting_length_of_file\)\ and\ not\ \(test_fsspec_pickle_round_trip_s3\)\ and\ not\ \(test_fsspec_raise_on_opening_file_not_found\)\ and\ not\ \(test_fsspec_read_specified_bytes_for_file\)\ and\ not\ \(test_fsspec_write_and_read_file\)\ and\ not\ \(test_writing_avro_file\)\ and\ not\ \(test_fsspec_converting_an_outputfile_to_an_inputfile_gcs\)\ and\ not\ \(test_fsspec_new_input_file_gcs\)\ and\ not\ \(test_fsspec_new_output_file_gcs\)\ and\ not\ \(test_fsspec_pickle_roundtrip_gcs\)\ and\ not\ \(test_config_200\)\ and\ not\ \(test_fsspec_converting_an_outputfile_to_an_inputfile_adls\)\ and\ not\ \(test_fsspec_new_abfss_output_file_adls\)\ and\ not\ \(test_fsspec_new_input_file_adls\)\ and\ not\ \(test_fsspec_pickle_round_trip_aldfs\)\ and\ not\ \(test_partitioned_write\)\ and\ not\ \(test_token_200_w_oauth2_server_uri\)\ and\ not\ \(test_converting_an_outputfile_to_an_inputfile_adls\)\ and\ not\ \(test_file_tell_adls\)\ and\ not\ \(test_getting_length_of_file_adls\)\ and\ not\ \(test_new_input_file_adls\)\ and\ not\ \(test_new_output_file_adls\)\ and\ not\ \(test_raise_on_opening_file_not_found_adls\)\ and\ not\ \(test_read_specified_bytes_for_file_adls\)\ and\ not\ \(test_write_and_read_file_adls\)\ and\ not\ \(test_getting_length_of_file_gcs\)\ and\ not\ \(test_read_not_struct_type\) -Wignore::ResourceWarning
ImportError while loading conftest &#x27;/build/source/tests/conftest.py&#x27;.
tests/conftest.py:52: in &lt;module&gt;
    from pyiceberg.catalog import Catalog, load_catalog
pyiceberg/catalog/__init__.py:52: in &lt;module&gt;
    from pyiceberg.serializers import ToOutputFile
pyiceberg/serializers.py:25: in &lt;module&gt;
    from pyiceberg.table.metadata import TableMetadata, TableMetadataUtil
pyiceberg/table/__init__.py:84: in &lt;module&gt;
    from pyiceberg.table.metadata import (
pyiceberg/table/metadata.py:347: in &lt;module&gt;
    class TableMetadataV1(TableMetadataCommonFields, IcebergBaseModel):
pyiceberg/table/metadata.py:365: in TableMetadataV1
    @model_validator(mode=&quot;after&quot;)
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/rwrj30fyi13wq7mhy3nkmyhxcxfv3015-python3.13-pydantic-2.12.4/lib/python3.13/site-packages/pydantic/functional_validators.py:725: in dec
    warnings.warn(
E   pydantic.warnings.PydanticDeprecatedSince212: Using `@model_validator` with mode=&#x27;after&#x27; on a classmethod is deprecated. Instead, use an instance method. See the documentation at https://docs.pydantic.dev/2.12/concepts/validators/#model-after-validator. Deprecated in Pydantic V2.12 to be removed in V3.0.</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist

  :white_check_mark: 50 packages built:

- aws-encryption-sdk-cli
- aws-encryption-sdk-cli.dist
- browsr
- browsr.dist
- datatrove
- datatrove.dist
- dvc-with-remotes
- dvc-with-remotes.dist
- instawow
- instawow.dist
- mcp-nixos
- mcp-nixos.dist
- ome_zarr (python313Packages.ome-zarr)
- ome_zarr.dist (python313Packages.ome-zarr.dist)
- oterm
- oterm.dist
- python313Packages.aioboto3
- python313Packages.aioboto3.dist
- python313Packages.aiohttp-client-cache
- python313Packages.aiohttp-client-cache.dist
- python313Packages.dvc-s3
- python313Packages.dvc-s3.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.karton-asciimagic
- python313Packages.karton-asciimagic.dist
- python313Packages.karton-autoit-ripper
- python313Packages.karton-autoit-ripper.dist
- python313Packages.karton-classifier
- python313Packages.karton-classifier.dist
- python313Packages.karton-config-extractor
- python313Packages.karton-config-extractor.dist
- python313Packages.karton-core
- python313Packages.karton-core.dist
- python313Packages.karton-dashboard
- python313Packages.karton-dashboard.dist
- python313Packages.karton-mwdb-reporter
- python313Packages.karton-mwdb-reporter.dist
- python313Packages.karton-yaramatcher
- python313Packages.karton-yaramatcher.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.pins
- python313Packages.pins.dist
- python313Packages.py-key-value-aio
- python313Packages.py-key-value-aio.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist
- python313Packages.s3fs
- python313Packages.s3fs.dist

---

Error logs: `aarch64-linux`

python313Packages.pyiceberg
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/integration -k not\ \(test_token_200\)\ and\ not\ \(test_token_200_without_optional_fields\)\ and\ not\ \(test_token_with_default_scope\)\ and\ not\ \(test_token_with_optional_oauth_params\)\ and\ not\ \(test_token_with_custom_scope\)\ and\ not\ \(test_datafusion_register_pyiceberg_tabl\)\ and\ not\ \(test_create_hive_client_with_kerberos\)\ and\ not\ \(test_create_hive_client_with_kerberos_using_context_manager\)\ and\ not\ \(test_checking_if_a_file_exists\)\ and\ not\ \(test_closing_a_file\)\ and\ not\ \(test_fsspec_file_tell\)\ and\ not\ \(test_fsspec_getting_length_of_file\)\ and\ not\ \(test_fsspec_pickle_round_trip_s3\)\ and\ not\ \(test_fsspec_raise_on_opening_file_not_found\)\ and\ not\ \(test_fsspec_read_specified_bytes_for_file\)\ and\ not\ \(test_fsspec_write_and_read_file\)\ and\ not\ \(test_writing_avro_file\)\ and\ not\ \(test_fsspec_converting_an_outputfile_to_an_inputfile_gcs\)\ and\ not\ \(test_fsspec_new_input_file_gcs\)\ and\ not\ \(test_fsspec_new_output_file_gcs\)\ and\ not\ \(test_fsspec_pickle_roundtrip_gcs\)\ and\ not\ \(test_config_200\)\ and\ not\ \(test_fsspec_converting_an_outputfile_to_an_inputfile_adls\)\ and\ not\ \(test_fsspec_new_abfss_output_file_adls\)\ and\ not\ \(test_fsspec_new_input_file_adls\)\ and\ not\ \(test_fsspec_pickle_round_trip_aldfs\)\ and\ not\ \(test_partitioned_write\)\ and\ not\ \(test_token_200_w_oauth2_server_uri\)\ and\ not\ \(test_converting_an_outputfile_to_an_inputfile_adls\)\ and\ not\ \(test_file_tell_adls\)\ and\ not\ \(test_getting_length_of_file_adls\)\ and\ not\ \(test_new_input_file_adls\)\ and\ not\ \(test_new_output_file_adls\)\ and\ not\ \(test_raise_on_opening_file_not_found_adls\)\ and\ not\ \(test_read_specified_bytes_for_file_adls\)\ and\ not\ \(test_write_and_read_file_adls\)\ and\ not\ \(test_getting_length_of_file_gcs\)\ and\ not\ \(test_read_not_struct_type\) -Wignore::ResourceWarning
ImportError while loading conftest &#x27;/build/source/tests/conftest.py&#x27;.
tests/conftest.py:52: in &lt;module&gt;
    from pyiceberg.catalog import Catalog, load_catalog
pyiceberg/catalog/__init__.py:52: in &lt;module&gt;
    from pyiceberg.serializers import ToOutputFile
pyiceberg/serializers.py:25: in &lt;module&gt;
    from pyiceberg.table.metadata import TableMetadata, TableMetadataUtil
pyiceberg/table/__init__.py:84: in &lt;module&gt;
    from pyiceberg.table.metadata import (
pyiceberg/table/metadata.py:347: in &lt;module&gt;
    class TableMetadataV1(TableMetadataCommonFields, IcebergBaseModel):
pyiceberg/table/metadata.py:365: in TableMetadataV1
    @model_validator(mode=&quot;after&quot;)
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/6k44mj8w3wslzc3p4lrfazrwirl2ya0w-python3.13-pydantic-2.12.4/lib/python3.13/site-packages/pydantic/functional_validators.py:725: in dec
    warnings.warn(
E   pydantic.warnings.PydanticDeprecatedSince212: Using `@model_validator` with mode=&#x27;after&#x27; on a classmethod is deprecated. Instead, use an instance method. See the documentation at https://docs.pydantic.dev/2.12/concepts/validators/#model-after-validator. Deprecated in Pydantic V2.12 to be removed in V3.0.</pre>
