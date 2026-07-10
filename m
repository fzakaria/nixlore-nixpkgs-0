From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pyogrio: 0.12.1 -> 0.13.0
Date: Fri, 10 Jul 2026 08:41:28 +0000
Message-ID: <539704.c4933590694@nixpkgs.nixlore.dev>
In-Reply-To: <539704@nixpkgs.nixlore.dev>
References: <539704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539704#issuecomment-4933590694
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539704`
Commit: `9fe4774aad9ed6e15ea8a42b13888e63e503c88a`

---
### `aarch64-darwin`

  :x: 10 packages failed to build:

- python313Packages.alphashape
- python313Packages.bsuite
- python313Packages.odc-stac
- python313Packages.pandera
- python313Packages.plotnine
- python314Packages.alphashape
- python314Packages.bsuite
- python314Packages.odc-stac
- python314Packages.pandera
- python314Packages.plotnine

  :white_check_mark: 40 packages built:

- cai
- overturemaps
- python313Packages.azure-kusto-data
- python313Packages.azure-kusto-ingest
- python313Packages.fiona
- python313Packages.folium
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.inequality
- python313Packages.libpysal
- python313Packages.mapclassify
- python313Packages.momepy
- python313Packages.msticpy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.osmnx
- python313Packages.pyogrio
- python313Packages.streamlit-folium
- python313Packages.wktutils
- python314Packages.azure-kusto-data
- python314Packages.azure-kusto-ingest
- python314Packages.fiona
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.inequality
- python314Packages.libpysal
- python314Packages.mapclassify
- python314Packages.momepy
- python314Packages.msticpy
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.osmnx
- python314Packages.pyogrio
- python314Packages.streamlit-folium
- python314Packages.wktutils

---

Error logs: `aarch64-darwin`

python313Packages.alphashape
<pre>            list(vertex)) for i,vertex in enumerate(results.vertices)}
        for edge in list(results.faces):
&gt;          self.assertTrue(any([(
               vertex_map[e[0]],
               vertex_map[e[1]],
               vertex_map[e[2]]) in expected_faces \
                    for e in itertools.combinations(edge, r=len(edge))]))
E          AssertionError: False is not true

tests/test_alphashape.py:123: AssertionError
=============================== warnings summary ===============================
tests/test_alphashape.py: 222 warnings
  /nix/store/gwp0a2bzis027gnzy3flgs3ik4v7hiil-python3.13-numpy-2.5.0/lib/python3.13/site-packages/numpy/matrixlib/defmatrix.py:1115: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    return matrix(concatenate(arr_rows, axis=0))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_alphashape.py::TestAlphashape::test_3_dimensional_regression - AssertionError: False is not true
FAILED tests/test_alphashape.py::TestAlphashape::test_3_dimensional_regression_with_dynamic_alpha - AssertionError: False is not true
=========== 2 failed, 7 passed, 3 deselected, 222 warnings in 1.84s ============</pre>

python313Packages.odc-stac
<pre>        assert xx.B02.shape[0] == 1
        assert xx.B02.odc.geobox is not None
        assert xx.B02.odc.geobox.crs == &quot;EPSG:3857&quot;
&gt;       assert xx.time.dtype == &quot;datetime64[ns]&quot;
E       AssertionError: assert dtype(&#x27;&lt;M8[us]&#x27;) == &#x27;datetime64[ns]&#x27;
E        +  where dtype(&#x27;&lt;M8[us]&#x27;) = &lt;xarray.DataArray &#x27;time&#x27; (time: 1)&gt; Size: 8B\narray([&#x27;2019-06-29T21:25:29.024000&#x27;], dtype=&#x27;datetime64[us]&#x27;)\nCoordinates:\n  * time         (time) datetime64[us] 8B 2019-06-29T21:25:29.024000\n    spatial_ref  int32 4B 3857.dtype
E        +    where &lt;xarray.DataArray &#x27;time&#x27; (time: 1)&gt; Size: 8B\narray([&#x27;2019-06-29T21:25:29.024000&#x27;], dtype=&#x27;datetime64[us]&#x27;)\nCoordinates:\n  * time         (time) datetime64[us] 8B 2019-06-29T21:25:29.024000\n    spatial_ref  int32 4B 3857 = &lt;xarray.Dataset&gt; Size: 10MB\nDimensions:      (y: 2282, x: 2284, time: 1)\nCoordinates:\n  * y            (y) float64 18k...B 3857\nData variables:\n    B02          (time, y, x) uint16 10MB dask.array&lt;chunksize=(1, 2282, 2284), meta=np.ndarray&gt;.time

tests/test_load.py:32: AssertionError
=============================== warnings summary ===============================
../../../../../store/sg3wlfcqf6rw6p5bv0ncba1dffajfdzj-python3.13-xarray-2026.04.0/lib/python3.13/site-packages/xarray/core/duck_array_ops.py:268
tests/test_load.py::test_group_items
tests/test_model.py::test_solar_day
  /nix/store/sg3wlfcqf6rw6p5bv0ncba1dffajfdzj-python3.13-xarray-2026.04.0/lib/python3.13/site-packages/xarray/core/duck_array_ops.py:268: UserWarning: no explicit representation of timezones available for np.datetime64
    return data.astype(dtype, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_load.py::test_stac_load_smoketest - AssertionError: assert dtype(&#x27;&lt;M8[us]&#x27;) == &#x27;datetime64[ns]&#x27;
= 1 failed, 73 passed, 1 skipped, 9 deselected, 1 xfailed, 3 warnings in 3.42s =</pre>

python313Packages.plotnine
<pre>FAILED tests/test_geom_linerange_pointrange.py::test_pointrange_aesthetics - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
FAILED tests/test_geom_qq_qq_line.py::test_normal - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
FAILED tests/test_geom_qq_qq_line.py::test_normal_with_line - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
FAILED tests/test_geom_quantile.py::test_lines - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
FAILED tests/test_geom_rug.py::test_coord_flip - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
FAILED tests/test_geom_segment.py::test_arrow - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
FAILED tests/test_geom_spoke.py::test_unmapped_angle - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
FAILED tests/test_ggplot_internals.py::test_after_scale_mapping - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
FAILED tests/test_ggplot_internals.py::test_to_pandas - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
FAILED tests/test_guide_internals.py::test_guide_legend_after_scale - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
FAILED tests/test_layers.py::test_inserting_layers - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
FAILED tests/test_scale_linetype.py::test_scale_linetype_manual_tuples - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
FAILED tests/test_scale_linetype.py::test_scale_linetype_strings_tuples - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
FAILED tests/test_scale_symlog.py::test_scale_y_symlog - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
FAILED tests/test_stat_hull.py::test_hull - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
FAILED tests/test_stat_summary_bin.py::test_discrete_x - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
FAILED tests/test_stat_summary_bin.py::test_continuous_x - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
FAILED tests/test_stat_summary_bin.py::test_setting_binwidth - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
FAILED tests/test_watermark.py::test_watermark - assert images not close: /nix/var/nix/builds/nix-22254-2659878767/source/te...
===== 34 failed, 88 passed, 1 skipped, 8 deselected, 48 warnings in 13.08s =====</pre>

python314Packages.alphashape
<pre>            list(vertex)) for i,vertex in enumerate(results.vertices)}
        for edge in list(results.faces):
&gt;          self.assertTrue(any([(
               vertex_map[e[0]],
               vertex_map[e[1]],
               vertex_map[e[2]]) in expected_faces \
                    for e in itertools.combinations(edge, r=len(edge))]))
E          AssertionError: False is not true

tests/test_alphashape.py:123: AssertionError
=============================== warnings summary ===============================
tests/test_alphashape.py: 222 warnings
  /nix/store/jh8gwgyqc6zxs6i4jyplfgmf9c0mzyx3-python3.14-numpy-2.5.0/lib/python3.14/site-packages/numpy/matrixlib/defmatrix.py:1115: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    return matrix(concatenate(arr_rows, axis=0))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_alphashape.py::TestAlphashape::test_3_dimensional_regression - AssertionError: False is not true
FAILED tests/test_alphashape.py::TestAlphashape::test_3_dimensional_regression_with_dynamic_alpha - AssertionError: False is not true
=========== 2 failed, 7 passed, 3 deselected, 222 warnings in 2.21s ============</pre>

python314Packages.odc-stac
<pre>        assert xx.B02.shape[0] == 1
        assert xx.B02.odc.geobox is not None
        assert xx.B02.odc.geobox.crs == &quot;EPSG:3857&quot;
&gt;       assert xx.time.dtype == &quot;datetime64[ns]&quot;
E       AssertionError: assert dtype(&#x27;&lt;M8[us]&#x27;) == &#x27;datetime64[ns]&#x27;
E        +  where dtype(&#x27;&lt;M8[us]&#x27;) = &lt;xarray.DataArray &#x27;time&#x27; (time: 1)&gt; Size: 8B\narray([&#x27;2019-06-29T21:25:29.024000&#x27;], dtype=&#x27;datetime64[us]&#x27;)\nCoordinates:\n  * time         (time) datetime64[us] 8B 2019-06-29T21:25:29.024000\n    spatial_ref  int32 4B 3857.dtype
E        +    where &lt;xarray.DataArray &#x27;time&#x27; (time: 1)&gt; Size: 8B\narray([&#x27;2019-06-29T21:25:29.024000&#x27;], dtype=&#x27;datetime64[us]&#x27;)\nCoordinates:\n  * time         (time) datetime64[us] 8B 2019-06-29T21:25:29.024000\n    spatial_ref  int32 4B 3857 = &lt;xarray.Dataset&gt; Size: 10MB\nDimensions:      (y: 2282, x: 2284, time: 1)\nCoordinates:\n  * y            (y) float64 18k...B 3857\nData variables:\n    B02          (time, y, x) uint16 10MB dask.array&lt;chunksize=(1, 2282, 2284), meta=np.ndarray&gt;.time

tests/test_load.py:32: AssertionError
=============================== warnings summary ===============================
../../../../../store/shwzqqs25qxbhf2jmfgaixkvhxy278gf-python3.14-xarray-2026.04.0/lib/python3.14/site-packages/xarray/core/duck_array_ops.py:268
tests/test_load.py::test_group_items
tests/test_model.py::test_solar_day
  /nix/store/shwzqqs25qxbhf2jmfgaixkvhxy278gf-python3.14-xarray-2026.04.0/lib/python3.14/site-packages/xarray/core/duck_array_ops.py:268: UserWarning: no explicit representation of timezones available for np.datetime64
    return data.astype(dtype, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_load.py::test_stac_load_smoketest - AssertionError: assert dtype(&#x27;&lt;M8[us]&#x27;) == &#x27;datetime64[ns]&#x27;
= 1 failed, 73 passed, 1 skipped, 9 deselected, 1 xfailed, 3 warnings in 3.74s =</pre>

python314Packages.plotnine
<pre>FAILED tests/test_geom_linerange_pointrange.py::test_pointrange_aesthetics - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
FAILED tests/test_geom_qq_qq_line.py::test_normal - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
FAILED tests/test_geom_qq_qq_line.py::test_normal_with_line - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
FAILED tests/test_geom_quantile.py::test_lines - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
FAILED tests/test_geom_rug.py::test_coord_flip - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
FAILED tests/test_geom_segment.py::test_arrow - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
FAILED tests/test_geom_spoke.py::test_unmapped_angle - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
FAILED tests/test_ggplot_internals.py::test_after_scale_mapping - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
FAILED tests/test_ggplot_internals.py::test_to_pandas - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
FAILED tests/test_guide_internals.py::test_guide_legend_after_scale - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
FAILED tests/test_layers.py::test_inserting_layers - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
FAILED tests/test_scale_linetype.py::test_scale_linetype_manual_tuples - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
FAILED tests/test_scale_linetype.py::test_scale_linetype_strings_tuples - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
FAILED tests/test_scale_symlog.py::test_scale_y_symlog - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
FAILED tests/test_stat_hull.py::test_hull - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
FAILED tests/test_stat_summary_bin.py::test_discrete_x - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
FAILED tests/test_stat_summary_bin.py::test_continuous_x - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
FAILED tests/test_stat_summary_bin.py::test_setting_binwidth - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
FAILED tests/test_watermark.py::test_watermark - assert images not close: /nix/var/nix/builds/nix-22254-2659878770/source/te...
===== 34 failed, 88 passed, 1 skipped, 8 deselected, 48 warnings in 13.48s =====</pre>
