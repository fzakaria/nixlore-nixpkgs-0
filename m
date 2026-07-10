From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.frictionless
Date: Fri, 10 Jul 2026 17:20:38 +0000
Message-ID: <540444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540444
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Pull latest `nixos-unstable`
2. Rebuild the host using `sudo nixos-rebuild switch --flake /etc/nixos#hostname`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/337022687

### Relevant log output
```console
=================================== FAILURES ===================================
_____________________ test_csv_parser_remote_non_ascii_url _____________________

self = <frictionless.system.parser.CellStreamWithErrorHandling object at 0x7fffbd4d0780>

    def __next__(self):
        try:
>           return cast(List[Any], self.cell_stream.__next__())  # type: ignore
                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^

frictionless/system/parser.py:197:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
frictionless/formats/csv/parser.py:29: in read_cell_stream_create
    sample = extract_samle(self.loader.text_stream)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

text_stream = <_io.TextIOWrapper encoding='utf-8'>

    def extract_samle(text_stream: types.ITextStream) -> types.ISample:
        sample: types.ISample = []
        while True:
            try:
>               sample.append(next(text_stream))  # type: ignore
                              ^^^^^^^^^^^^^^^^^
E               UnicodeDecodeError: 'utf-8' codec can't decode byte 0xa3 in position 103: invalid start byte

frictionless/formats/csv/parser.py:84: UnicodeDecodeError

The above exception was the direct cause of the following exception:

    @pytest.mark.vcr
    def test_csv_parser_remote_non_ascii_url():
        path = "http://data.defra.gov.uk/ops/government_procurement_card/over_£500_GPC_apr_2013.csv"
>       with TableResource(path=path) as resource:
             ^^^^^^^^^^^^^^^^^^^^^^^^

frictionless/formats/csv/__spec__/test_parser.py:124:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
frictionless/resource/resource.py:261: in __enter__
    self.open()
frictionless/resources/table.py:161: in open
    self.__open_parser()
frictionless/resources/table.py:178: in __open_parser
    self.__parser.open()
frictionless/system/parser.py:96: in open
    self.__cell_stream = self.read_cell_stream()
                         ^^^^^^^^^^^^^^^^^^^^^^^
frictionless/system/parser.py:137: in read_cell_stream
    for cells in cell_stream:
                 ^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <frictionless.system.parser.CellStreamWithErrorHandling object at 0x7fffbd4d0780>

    def __next__(self):
        try:
            return cast(List[Any], self.cell_stream.__next__())  # type: ignore
        except StopIteration:
            raise
        except FrictionlessException:
            raise
        except (platform.zipfile.BadZipFile, platform.gzip.BadGzipFile) as exception:
            error = errors.CompressionError(note=str(exception))
            raise FrictionlessException(error)
        except UnicodeDecodeError as exception:
            error = errors.EncodingError(note=str(exception))
>           raise FrictionlessException(error) from exception
E           frictionless.exception.FrictionlessException: [encoding-error] The data source could not be successfully decoded: 'utf-8' codec can't decode byte 0xa3 in position 103: invalid start byte

frictionless/system/parser.py:207: FrictionlessException
________________________ test_schema_to_markdown_table _________________________

    def test_schema_to_markdown_table():
        schema = Schema.from_descriptor(SCHEMA)

        # Read
        expected_file_path = "data/fixtures/output-markdown/schema-table.md"
        with open(expected_file_path, encoding="utf-8") as file:
>           assert schema.to_markdown(table=True).strip() == file.read().strip()
E           AssertionError: assert '## `schema`\...} | Age     |' == '## `schema`\...} | Age     |'
E
E             Skipping 206 identical leading characters in diff, use -v to show
E             Skipping 68 identical trailing characters in diff, use -v to show
E             - um': 1} |         |
E             ?           ^^^
E             + um': 1} | nan     |
E             ?           ^^^
E               |

frictionless/formats/markdown/__spec__/test_mapper.py:242: AssertionError
______________ test_pandas_parser_nan_in_integer_resource_column _______________

    def test_pandas_parser_nan_in_integer_resource_column():
        # see issue 1109
        res = TableResource(
            data=[
                ["int", "number", "string"],
                ["1", "2.3", "string"],
                ["", "4.3", "string"],
                ["3", "3.14", "string"],
            ]
        )
        df = res.to_pandas()
>       assert all(df.dtypes.values == pd.array([pd.Int64Dtype(), float, object]))  # type: ignore
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       assert False
E        +  where False = all(array([Int64D... dtype=object) == <NumpyExtensi... dtype: object
E
E           Use -v to get more diff)

frictionless/formats/pandas/__spec__/test_parser.py:115: AssertionError
_________________ test_pandas_parser_nan_in_integer_csv_column _________________

    def test_pandas_parser_nan_in_integer_csv_column():
        # see issue 1109
        res = TableResource(path="data/issue-1109.csv")
        df = res.to_pandas()
>       assert all(df.dtypes.values == pd.array([pd.Int64Dtype(), float, object]))  # type: ignore
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       assert False
E        +  where False = all(array([Int64D... dtype=object) == <NumpyExtensi... dtype: object
E
E           Use -v to get more diff)

frictionless/formats/pandas/__spec__/test_parser.py:122: AssertionError
___________ test_pandas_parser_nan_with_field_type_information_1143 ____________

    def test_pandas_parser_nan_with_field_type_information_1143():
        descriptor = {
            "dialect": {"delimiter": ","},
            "name": "issue-1109",
            "path": "data/issue-1109.csv",
            "schema": {
                "fields": [
                    {"name": "int", "type": "integer"},
                    {"name": "number", "type": "number"},
                    {"name": "string", "type": "string"},
                ]
            },
        }
        res = TableResource.from_descriptor(descriptor)
        df = res.to_pandas()
>       assert all(df.dtypes.values == pd.array([pd.Int64Dtype(), float, object]))  # type: ignore
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       assert False
E        +  where False = all(array([Int64D... dtype=object) == <NumpyExtensi... dtype: object
E
E           Use -v to get more diff)

frictionless/formats/pandas/__spec__/test_parser.py:276: AssertionError
__________ test_pandas_parser_nan_without_field_type_information_1143 __________

    def test_pandas_parser_nan_without_field_type_information_1143():
        descriptor = {
            "dialect": {"delimiter": ","},
            "name": "issue-1109",
            "path": "data/issue-1109.csv",
            "schema": {
                "fields": [
                    {"name": "int", "type": "any"},
                    {"name": "number", "type": "any"},
                    {"name": "string", "type": "any"},
                ]
            },
        }
        res = TableResource.from_descriptor(descriptor)
        df = res.to_pandas()
>       assert all(df.dtypes.values == pd.array([object, object, object]))  # type: ignore
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       assert False
E        +  where False = all(array([<Strin... dtype=object) == <NumpyExtensi... dtype: object
E
E           Use -v to get more diff)

frictionless/formats/pandas/__spec__/test_parser.py:294: AssertionError
_____________ test_pandas_parser_preserve_datetime_field_type_1138 _____________

    def test_pandas_parser_preserve_datetime_field_type_1138():
        descriptor = {
            "name": "article",
            "schema": {
                "fields": [
                    {"name": "id", "type": "integer"},
                    {"name": "datetime", "type": "date"},
                ]
            },
            "data": [
                ["id", "datetime"],
                ["1", "2020-01-01 15:00:00"],
                ["2", "2020-01-01 15:00:00"],
            ],
        }
        resource = TableResource.from_descriptor(descriptor)
        df = resource.to_pandas()
>       assert is_datetime64_ns_dtype(df.dtypes.values[1])  # type: ignore
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       AssertionError: assert False
E        +  where False = is_datetime64_ns_dtype(dtype('<M8[s]'))

frictionless/formats/pandas/__spec__/test_parser.py:314: AssertionError
________________ test_pandas_parser_test_issue_sample_data_1138 ________________

    def test_pandas_parser_test_issue_sample_data_1138():
        descriptor = {
            "path": "data/issue-1138.csv",
            "name": "pegeldaten-schleswig-holstein-114515",
            "profile": "tabular-data-resource",
            "format": "csv",
            "encoding": "iso8859-1",
            "dialect": {"delimiter": ";"},
            "schema": {
                "fields": [
                    {"type": "date", "format": "%d.%m.%Y", "name": "Zeit [MEZ]"},
                    {"type": "integer", "name": "Wasserstand"},
                    {
                        "type": "string",
                        "name": "Status",
                        "constraints": {
                            "enum": ["qualitätsgesichert", "nicht qualitätsgesichert"]
                        },
                    },
                ]
            },
        }
        resource = TableResource.from_descriptor(descriptor)
        df = resource.to_pandas()
>       assert is_datetime64_ns_dtype(df.dtypes.values[0])  # type: ignore
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       AssertionError: assert False
E        +  where False = is_datetime64_ns_dtype(dtype('<M8[s]'))

frictionless/formats/pandas/__spec__/test_parser.py:341: AssertionError
_______________________ test_package_infer_non_utf8_file _______________________

    def test_package_infer_non_utf8_file():
        package = Package(["data/table-with-accents.csv"])
        package.infer()
        assert len(package.resources) == 1
>       assert package.resources[0].encoding == "iso8859-1"
E       AssertionError: assert 'cp1252' == 'iso8859-1'
E
E         - iso8859-1
E         + cp1252

frictionless/package/__spec__/test_infer.py:78: AssertionError
_______________ test_resource_wrong_encoding_detection_issue_265 _______________

    def test_resource_wrong_encoding_detection_issue_265():
        with TableResource(path="data/accent.csv") as resource:
            #  assert resource.encoding == "iso8859-1"
>           assert resource.encoding == "mac-roman"
E           AssertionError: assert 'cp1258' == 'mac-roman'
E
E             - mac-roman
E             + cp1258

frictionless/resources/__spec__/table/test_general.py:255: AssertionError
__________________________ test_remote_loader_latin1 ___________________________

self = <frictionless.system.parser.CellStreamWithErrorHandling object at 0x7fff67aa67b0>

    def __next__(self):
        try:
>           return cast(List[Any], self.cell_stream.__next__())  # type: ignore
                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^

frictionless/system/parser.py:197:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
frictionless/formats/csv/parser.py:29: in read_cell_stream_create
    sample = extract_samle(self.loader.text_stream)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

text_stream = <_io.TextIOWrapper encoding='utf-8'>

    def extract_samle(text_stream: types.ITextStream) -> types.ISample:
        sample: types.ISample = []
        while True:
            try:
>               sample.append(next(text_stream))  # type: ignore
                              ^^^^^^^^^^^^^^^^^
E               UnicodeDecodeError: 'utf-8' codec can't decode byte 0xa9 in position 20: invalid start byte

frictionless/formats/csv/parser.py:84: UnicodeDecodeError

The above exception was the direct cause of the following exception:

    @pytest.mark.vcr
    @pytest.mark.skipif(sys.version_info < (3, 10), reason="pytest-vcr bug in Python3.8/9")
    def test_remote_loader_latin1():
        # Github returns wrong encoding `utf-8`
>       with TableResource(path=BASEURL % "data/latin1.csv") as resource:
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

frictionless/schemes/remote/__spec__/test_loader.py:29:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
frictionless/resource/resource.py:261: in __enter__
    self.open()
frictionless/resources/table.py:161: in open
    self.__open_parser()
frictionless/resources/table.py:178: in __open_parser
    self.__parser.open()
frictionless/system/parser.py:96: in open
    self.__cell_stream = self.read_cell_stream()
                         ^^^^^^^^^^^^^^^^^^^^^^^
frictionless/system/parser.py:137: in read_cell_stream
    for cells in cell_stream:
                 ^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <frictionless.system.parser.CellStreamWithErrorHandling object at 0x7fff67aa67b0>

    def __next__(self):
        try:
            return cast(List[Any], self.cell_stream.__next__())  # type: ignore
        except StopIteration:
            raise
        except FrictionlessException:
            raise
        except (platform.zipfile.BadZipFile, platform.gzip.BadGzipFile) as exception:
            error = errors.CompressionError(note=str(exception))
            raise FrictionlessException(error)
        except UnicodeDecodeError as exception:
            error = errors.EncodingError(note=str(exception))
>           raise FrictionlessException(error) from exception
E           frictionless.exception.FrictionlessException: [encoding-error] The data source could not be successfully decoded: 'utf-8' codec can't decode byte 0xa9 in position 20: invalid start byte

frictionless/system/parser.py:207: FrictionlessException
=============================== warnings summary ===============================
../../nix/store/16b7qk569x4v836n226vl7kyxlq4ly9f-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/config/__init__.py:1434
  /nix/store/16b7qk569x4v836n226vl7kyxlq4ly9f-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: env_files

    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

frictionless/formats/parquet/__spec__/test_parser.py::test_parquet_parser
  /nix/store/my5gcx56g9qsask7zp0gamsf82yz0lpr-python3.14-fastparquet-2026.5.0/lib/python3.14/site-packages/fastparquet/converted_types.py:37: DeprecationWarning: The 'generic' unit for NumPy timedelta is deprecated, and will raise an error in the future. This includes implicit conversion of bare integers (e.g. `+ 1`).Please use a specific unit instead.
    nat = np.datetime64('NaT').view('int64')

frictionless/formats/parquet/__spec__/test_parser.py::test_parquet_parser
  /nix/store/my5gcx56g9qsask7zp0gamsf82yz0lpr-python3.14-fastparquet-2026.5.0/lib/python3.14/site-packages/fastparquet/writer.py:30: DeprecationWarning: The 'generic' unit for NumPy timedelta is deprecated, and will raise an error in the future. This includes implicit conversion of bare integers (e.g. `+ 1`).Please use a specific unit instead.
    nat = np.datetime64('NaT').view('int64')

frictionless/formats/parquet/__spec__/test_parser.py::test_parquet_parser_write_datetime_field_with_timezone
  /nix/store/my5gcx56g9qsask7zp0gamsf82yz0lpr-python3.14-fastparquet-2026.5.0/lib/python3.14/site-packages/fastparquet/core.py:509: DeprecationWarning: The 'generic' unit for NumPy timedelta is deprecated, and will raise an error in the future. This includes implicit conversion of bare integers (e.g. `+ 1`).Please use a specific unit instead.
    my_nan = assign.dtype.type("NaT")

frictionless/package/__spec__/test_profile.py::test_package_profiles_invalid_local
frictionless/package/__spec__/test_profile.py::test_package_profiles_invalid_local_from_descriptor
frictionless/package/__spec__/test_profile.py::test_package_profiles_from_descriptor_standards_v1
frictionless/package/__spec__/test_security.py::test_package_external_profile_invalid_local_from_descriptor_unsafe_trusted
  /build/source/frictionless/metadata/metadata.py:375: DeprecationWarning: Automatically retrieving remote references can be a security vulnerability and is discouraged by the JSON Schema specifications. Relying on this behavior is deprecated and will shortly become an error. If you are sure you want to remotely retrieve your reference and that it is safe to do so, you can find instructions for doing so via referencing.Registry in the referencing documentation (https://referencing.readthedocs.org).
    for error in validator.iter_errors(descriptor):  # type: ignore

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED frictionless/formats/csv/__spec__/test_parser.py::test_csv_parser_remote_non_ascii_url - frictionless.exception.FrictionlessException: [encoding-error] The data sou...
FAILED frictionless/formats/markdown/__spec__/test_mapper.py::test_schema_to_markdown_table - AssertionError: assert '## `schema`\...} | Age     |' == '## `schema`\...} ...
FAILED frictionless/formats/pandas/__spec__/test_parser.py::test_pandas_parser_nan_in_integer_resource_column - assert False
FAILED frictionless/formats/pandas/__spec__/test_parser.py::test_pandas_parser_nan_in_integer_csv_column - assert False
FAILED frictionless/formats/pandas/__spec__/test_parser.py::test_pandas_parser_nan_with_field_type_information_1143 - assert False
FAILED frictionless/formats/pandas/__spec__/test_parser.py::test_pandas_parser_nan_without_field_type_information_1143 - assert False
FAILED frictionless/formats/pandas/__spec__/test_parser.py::test_pandas_parser_preserve_datetime_field_type_1138 - AssertionError: assert False
FAILED frictionless/formats/pandas/__spec__/test_parser.py::test_pandas_parser_test_issue_sample_data_1138 - AssertionError: assert False
FAILED frictionless/package/__spec__/test_infer.py::test_package_infer_non_utf8_file - AssertionError: assert 'cp1252' == 'iso8859-1'
FAILED frictionless/resources/__spec__/table/test_general.py::test_resource_wrong_encoding_detection_issue_265 - AssertionError: assert 'cp1258' == 'mac-roman'
FAILED frictionless/schemes/remote/__spec__/test_loader.py::test_remote_loader_latin1 - frictionless.exception.FrictionlessException: [encoding-error] The data sou...
=== 11 failed, 1646 passed, 272 skipped, 30 deselected, 8 warnings in 32.79s ===
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.11 (Zokor), 26.11.20260705.d407951`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`

### Notify maintainers

@zhaofengli

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540444
