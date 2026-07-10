From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pyogrio: 0.12.1 -> 0.13.0
Date: Fri, 10 Jul 2026 01:51:19 +0000
Message-ID: <539704.c4931237517@nixpkgs.nixlore.dev>
In-Reply-To: <539704@nixpkgs.nixlore.dev>
References: <539704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539704#issuecomment-4931237517
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539704`
Commit: `9fe4774aad9ed6e15ea8a42b13888e63e503c88a`

---
### `x86_64-linux`

  :x: 21 packages failed to build:

- pyspread
- python313Packages.bsuite
- python313Packages.crawl4ai
- python313Packages.inequality
- python313Packages.lida
- python313Packages.mapclassify
- python313Packages.momepy
- python313Packages.odc-stac
- python313Packages.pandera
- python313Packages.plotnine
- python313Packages.shimmy
- python313Packages.vmas
- python314Packages.bsuite
- python314Packages.crawl4ai
- python314Packages.inequality
- python314Packages.lida
- python314Packages.mapclassify
- python314Packages.momepy
- python314Packages.odc-stac
- python314Packages.pandera
- python314Packages.plotnine

  :white_check_mark: 38 packages built:

- cai
- overturemaps
- python313Packages.alphashape
- python313Packages.azure-kusto-data
- python313Packages.azure-kusto-ingest
- python313Packages.fiona
- python313Packages.folium
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.libpysal
- python313Packages.msticpy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.osmnx
- python313Packages.pyogrio
- python313Packages.streamlit-folium
- python313Packages.wktutils
- python314Packages.alphashape
- python314Packages.azure-kusto-data
- python314Packages.azure-kusto-ingest
- python314Packages.fiona
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.libpysal
- python314Packages.msticpy
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.osmnx
- python314Packages.pyogrio
- python314Packages.streamlit-folium
- python314Packages.wktutils
- supercell-wx
- tests.home-assistant-components.azure_data_explorer

---

Error logs: `x86_64-linux`

python313Packages.mapclassify
<pre>  /build/source/mapclassify/classifiers.py:2818: DeprecationWarning: Setting the shape on a NumPy array has been deprecated in NumPy 2.5.
  As an alternative, you can create a new view using np.reshape (with copy=False if needed).
    x.shape = (x.size, 1)

mapclassify/tests/test_mapclassify.py::TestKClassifiers::test_K_classifiers
  /build/source/mapclassify/classifiers.py:3096: UserWarning: Numba not installed. Using slow pure python version.
    best = gadf(y, &quot;FisherJenks&quot;, maxk=len(y) - 1, pct=pct)

mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png]
  /build/source/mapclassify/value_by_alpha.py:190: UserWarning: Numba not installed. Using slow pure python version.
    x_bins = classify(x, classifier, **x_classification_kwds)

mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png]
  /build/source/mapclassify/value_by_alpha.py:196: UserWarning: Numba not installed. Using slow pure python version.
    y_bins = classify(y, classifier, **y_classification_kwds)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend[png] - matplotlib.testing.exceptions.ImageComparisonFailure: images not close (RMS...
========== 1 failed, 83 passed, 2 deselected, 102 warnings in 10.54s ===========</pre>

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
../../nix/store/9spl8f8knk90zhjras88yfc6b42k44h1-python3.13-xarray-2026.04.0/lib/python3.13/site-packages/xarray/core/duck_array_ops.py:268
tests/test_load.py::test_group_items
tests/test_model.py::test_solar_day
  /nix/store/9spl8f8knk90zhjras88yfc6b42k44h1-python3.13-xarray-2026.04.0/lib/python3.13/site-packages/xarray/core/duck_array_ops.py:268: UserWarning: no explicit representation of timezones available for np.datetime64
    return data.astype(dtype, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_load.py::test_stac_load_smoketest - AssertionError: assert dtype(&#x27;&lt;M8[us]&#x27;) == &#x27;datetime64[ns]&#x27;
= 1 failed, 73 passed, 1 skipped, 9 deselected, 1 xfailed, 3 warnings in 2.24s =</pre>

python313Packages.plotnine
<pre>FAILED tests/test_geom_linerange_pointrange.py::test_pointrange_aesthetics - assert images not close: /build/source/tests/result_images/test_geom_linera...
FAILED tests/test_geom_qq_qq_line.py::test_normal - assert images not close: /build/source/tests/result_images/test_geom_qq_qq_...
FAILED tests/test_geom_qq_qq_line.py::test_normal_with_line - assert images not close: /build/source/tests/result_images/test_geom_qq_qq_...
FAILED tests/test_geom_quantile.py::test_lines - assert images not close: /build/source/tests/result_images/test_geom_quanti...
FAILED tests/test_geom_rug.py::test_coord_flip - assert images not close: /build/source/tests/result_images/test_geom_rug/co...
FAILED tests/test_geom_segment.py::test_arrow - assert images not close: /build/source/tests/result_images/test_geom_segmen...
FAILED tests/test_geom_spoke.py::test_unmapped_angle - assert images not close: /build/source/tests/result_images/test_geom_spoke/...
FAILED tests/test_ggplot_internals.py::test_after_scale_mapping - assert images not close: /build/source/tests/result_images/test_ggplot_inte...
FAILED tests/test_ggplot_internals.py::test_to_pandas - assert images not close: /build/source/tests/result_images/test_ggplot_inte...
FAILED tests/test_guide_internals.py::test_guide_legend_after_scale - assert images not close: /build/source/tests/result_images/test_guide_inter...
FAILED tests/test_layers.py::test_inserting_layers - assert images not close: /build/source/tests/result_images/test_layers/inse...
FAILED tests/test_scale_linetype.py::test_scale_linetype_manual_tuples - assert images not close: /build/source/tests/result_images/test_scale_linet...
FAILED tests/test_scale_linetype.py::test_scale_linetype_strings_tuples - assert images not close: /build/source/tests/result_images/test_scale_linet...
FAILED tests/test_scale_symlog.py::test_scale_y_symlog - assert images not close: /build/source/tests/result_images/test_scale_symlo...
FAILED tests/test_stat_hull.py::test_hull - assert images not close: /build/source/tests/result_images/test_stat_hull/h...
FAILED tests/test_stat_summary_bin.py::test_discrete_x - assert images not close: /build/source/tests/result_images/test_stat_summar...
FAILED tests/test_stat_summary_bin.py::test_continuous_x - assert images not close: /build/source/tests/result_images/test_stat_summar...
FAILED tests/test_stat_summary_bin.py::test_setting_binwidth - assert images not close: /build/source/tests/result_images/test_stat_summar...
FAILED tests/test_watermark.py::test_watermark - assert images not close: /build/source/tests/result_images/test_watermark/w...
===== 34 failed, 88 passed, 1 skipped, 8 deselected, 95 warnings in 33.05s =====</pre>

python314Packages.mapclassify
<pre>  /build/source/mapclassify/classifiers.py:2818: DeprecationWarning: Setting the shape on a NumPy array has been deprecated in NumPy 2.5.
  As an alternative, you can create a new view using np.reshape (with copy=False if needed).
    x.shape = (x.size, 1)

mapclassify/tests/test_mapclassify.py::TestKClassifiers::test_K_classifiers
  /build/source/mapclassify/classifiers.py:3096: UserWarning: Numba not installed. Using slow pure python version.
    best = gadf(y, &quot;FisherJenks&quot;, maxk=len(y) - 1, pct=pct)

mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png]
  /build/source/mapclassify/value_by_alpha.py:190: UserWarning: Numba not installed. Using slow pure python version.
    x_bins = classify(x, classifier, **x_classification_kwds)

mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png]
  /build/source/mapclassify/value_by_alpha.py:196: UserWarning: Numba not installed. Using slow pure python version.
    y_bins = classify(y, classifier, **y_classification_kwds)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend[png] - matplotlib.testing.exceptions.ImageComparisonFailure: images not close (RMS...
========== 1 failed, 83 passed, 2 deselected, 102 warnings in 10.10s ===========</pre>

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
../../nix/store/4w4fslkvs9mibfwmzp9hqgl653rp65jl-python3.14-xarray-2026.04.0/lib/python3.14/site-packages/xarray/core/duck_array_ops.py:268
tests/test_load.py::test_group_items
tests/test_model.py::test_solar_day
  /nix/store/4w4fslkvs9mibfwmzp9hqgl653rp65jl-python3.14-xarray-2026.04.0/lib/python3.14/site-packages/xarray/core/duck_array_ops.py:268: UserWarning: no explicit representation of timezones available for np.datetime64
    return data.astype(dtype, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_load.py::test_stac_load_smoketest - AssertionError: assert dtype(&#x27;&lt;M8[us]&#x27;) == &#x27;datetime64[ns]&#x27;
= 1 failed, 73 passed, 1 skipped, 9 deselected, 1 xfailed, 3 warnings in 2.14s =</pre>

python314Packages.plotnine
<pre>FAILED tests/test_geom_linerange_pointrange.py::test_pointrange_aesthetics - assert images not close: /build/source/tests/result_images/test_geom_linera...
FAILED tests/test_geom_qq_qq_line.py::test_normal - assert images not close: /build/source/tests/result_images/test_geom_qq_qq_...
FAILED tests/test_geom_qq_qq_line.py::test_normal_with_line - assert images not close: /build/source/tests/result_images/test_geom_qq_qq_...
FAILED tests/test_geom_quantile.py::test_lines - assert images not close: /build/source/tests/result_images/test_geom_quanti...
FAILED tests/test_geom_rug.py::test_coord_flip - assert images not close: /build/source/tests/result_images/test_geom_rug/co...
FAILED tests/test_geom_segment.py::test_arrow - assert images not close: /build/source/tests/result_images/test_geom_segmen...
FAILED tests/test_geom_spoke.py::test_unmapped_angle - assert images not close: /build/source/tests/result_images/test_geom_spoke/...
FAILED tests/test_ggplot_internals.py::test_after_scale_mapping - assert images not close: /build/source/tests/result_images/test_ggplot_inte...
FAILED tests/test_ggplot_internals.py::test_to_pandas - assert images not close: /build/source/tests/result_images/test_ggplot_inte...
FAILED tests/test_guide_internals.py::test_guide_legend_after_scale - assert images not close: /build/source/tests/result_images/test_guide_inter...
FAILED tests/test_layers.py::test_inserting_layers - assert images not close: /build/source/tests/result_images/test_layers/inse...
FAILED tests/test_scale_linetype.py::test_scale_linetype_manual_tuples - assert images not close: /build/source/tests/result_images/test_scale_linet...
FAILED tests/test_scale_linetype.py::test_scale_linetype_strings_tuples - assert images not close: /build/source/tests/result_images/test_scale_linet...
FAILED tests/test_scale_symlog.py::test_scale_y_symlog - assert images not close: /build/source/tests/result_images/test_scale_symlo...
FAILED tests/test_stat_hull.py::test_hull - assert images not close: /build/source/tests/result_images/test_stat_hull/h...
FAILED tests/test_stat_summary_bin.py::test_discrete_x - assert images not close: /build/source/tests/result_images/test_stat_summar...
FAILED tests/test_stat_summary_bin.py::test_continuous_x - assert images not close: /build/source/tests/result_images/test_stat_summar...
FAILED tests/test_stat_summary_bin.py::test_setting_binwidth - assert images not close: /build/source/tests/result_images/test_stat_summar...
FAILED tests/test_watermark.py::test_watermark - assert images not close: /build/source/tests/result_images/test_watermark/w...
===== 34 failed, 88 passed, 1 skipped, 8 deselected, 95 warnings in 33.33s =====</pre>
