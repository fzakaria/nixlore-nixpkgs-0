From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Pkgs.pyogrio
Date: Fri, 10 Jul 2026 07:34:10 +0000
Message-ID: <540233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540233
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

github:NixOS/nixpkgs/1f67b2542cd28cacf647a01bad01c3ea762f5c62#legacyPackages.x86_64-linux.python3.pkgs.pyogrio

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/336826963

### Relevant log output

```console
=================================== FAILURES ===================================
______________________ test_write_float_nan_null[float32] ______________________

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/test_write_float_nan_null_floa0')
dtype = 'float32'

    @pytest.mark.parametrize("dtype", ["float32", "float64"])
    def test_write_float_nan_null(tmp_path, dtype):
        # Point(0, 0)
        geometry = np.array(
            [bytes.fromhex("010100000000000000000000000000000000000000")] * 2,
            dtype=object,
        )
        field_data = [np.array([1.5, np.nan], dtype=dtype)]
        fields = ["col"]
        meta = {"geometry_type": "Point", "crs": "EPSG:4326"}
        filename = tmp_path / "test.geojson"
    
        # default nan_as_null=True
        write(filename, geometry, field_data, fields, **meta)
        with open(filename) as f:
            content = f.read()
>       assert '{ "col": null }' in content
E       assert '{ "col": null }' in '{\n"type": "FeatureCollection",\n"name": "test",\n"crs": { "type": "name", "properties": { "name": "urn:ogc:def:crs:O...[0.0,0.0]}},\n{"type":"Feature","properties":{"col":null},"geometry":{"type":"Point","coordinates":[0.0,0.0]}}\n]\n}\n'

pyogrio/tests/test_raw_io.py:1057: AssertionError
______________________ test_write_float_nan_null[float64] ______________________

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/test_write_float_nan_null_floa1')
dtype = 'float64'

    @pytest.mark.parametrize("dtype", ["float32", "float64"])
    def test_write_float_nan_null(tmp_path, dtype):
        # Point(0, 0)
        geometry = np.array(
            [bytes.fromhex("010100000000000000000000000000000000000000")] * 2,
            dtype=object,
        )
        field_data = [np.array([1.5, np.nan], dtype=dtype)]
        fields = ["col"]
        meta = {"geometry_type": "Point", "crs": "EPSG:4326"}
        filename = tmp_path / "test.geojson"
    
        # default nan_as_null=True
        write(filename, geometry, field_data, fields, **meta)
        with open(filename) as f:
            content = f.read()
>       assert '{ "col": null }' in content
E       assert '{ "col": null }' in '{\n"type": "FeatureCollection",\n"name": "test",\n"crs": { "type": "name", "properties": { "name": "urn:ogc:def:crs:O...[0.0,0.0]}},\n{"type":"Feature","properties":{"col":null},"geometry":{"type":"Point","coordinates":[0.0,0.0]}}\n]\n}\n'

pyogrio/tests/test_raw_io.py:1057: AssertionError
=============================== warnings summary ===============================
pyogrio/tests/test_raw_io.py::test_write_gdalclose_error
  /build/source/pyogrio/raw.py:733: RuntimeWarning: HTTP response code on https://non-existing-bucket.s3.us-east-1.amazonaws.com/test.geojson: 0
    ogr_write(

pyogrio/tests/test_raw_io.py::test_read_write_datetime
  /build/source/pyogrio/tests/test_raw_io.py:911: DeprecationWarning: The 'generic' unit for NumPy timedelta is deprecated, and will raise an error in the future. This includes implicit conversion of bare integers (e.g. `+ 1`).Please use a specific unit instead.
    np.array([np.datetime64("NaT"), None], dtype="datetime64[ms]"),

pyogrio/tests/test_raw_io.py::test_read_write_datetime
pyogrio/tests/test_raw_io.py::test_read_write_datetime
  /build/source/pyogrio/raw.py:200: DeprecationWarning: The 'generic' unit for NumPy timedelta is deprecated, and will raise an error in the future. This includes implicit conversion of bare integers (e.g. `+ 1`).Please use a specific unit instead.
    return ogr_read(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pyogrio/tests/test_raw_io.py::test_write_float_nan_null[float32] - assert '{ "col": null }' in '{\n"type": "FeatureCollection",\n"name": "test...
FAILED pyogrio/tests/test_raw_io.py::test_write_float_nan_null[float64] - assert '{ "col": null }' in '{\n"type": "FeatureCollection",\n"name": "test...
===== 2 failed, 304 passed, 69 skipped, 6 deselected, 4 warnings in 3.19s ======
```

### Additional context

(dependency of geopandas)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.11 (Zokor), j_998d661_20260702095201`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/3jf4d4112l53ydpqzrvdy03qfnc0zvv2-source`

### Notify maintainers

@NixOS/geospatial 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [ ] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540233
