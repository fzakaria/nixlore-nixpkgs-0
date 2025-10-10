From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] geoarrow-c: 0.1.3 -> 0.3.1
Date: Fri, 10 Oct 2025 08:58:46 +0000
Message-ID: <447186.c3388965869@nixpkgs.nixlore.dev>
In-Reply-To: <447186@nixpkgs.nixlore.dev>
References: <447186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447186#issuecomment-3388965869
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447186`
Commit: `36e94233a4f615a95ff6de9c23dc4075e6c8269f`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist

  :white_check_mark: 4 packages built:

- python312Packages.geoarrow-c
- python312Packages.geoarrow-c.dist
- python313Packages.geoarrow-c
- python313Packages.geoarrow-c.dist

---

Error logs: `x86_64-linux`

python312Packages.geoarrow-pyarrow
<pre>            assert index_geoarrow_nostats.column(0) == index_wkt.column(0)
            assert index_both.column(0) == index_wkt.column(0)

            # The wkt index should be the same in index_both and index_wkt
            assert index_both.column(&quot;geometry_wkt&quot;) == index_wkt.column(&quot;geometry&quot;)

            # The geoarrow index should be the same everywhere
&gt;           assert index_geoarrow_nostats.column(&quot;geometry&quot;) == index_geoarrow.column(
                &quot;geometry&quot;
            )
E           assert &lt;pyarrow.lib....  15.5\n    ]\n] == &lt;pyarrow.lib....  15.5\n    ]\n]
E
E             Use -v to get more diff

tests/test_dataset.py:175: AssertionError
=========================== short test summary info ============================
FAILED tests/test_compute.py::test_box - assert &lt;pyarrow.lib....  1,\n    3\n  ] == &lt;pyarrow.lib....  1,\n    3\n  ]
FAILED tests/test_compute.py::test_box_agg - AssertionError: assert &lt;pyarrow.Stru...&#x27;ymax&#x27;, 3.0)]&gt; == &lt;pyarrow.Stru...&#x27;y...
FAILED tests/test_dataset.py::test_geodataset_parquet_index_rowgroups - assert &lt;pyarrow.lib....  15.5\n    ]\n] == &lt;pyarrow.lib....  15.5\n    ]\n]
================= 3 failed, 73 passed, 11 deselected in 0.81s ==================</pre>

python313Packages.geoarrow-pyarrow
<pre>            assert index_geoarrow_nostats.column(0) == index_wkt.column(0)
            assert index_both.column(0) == index_wkt.column(0)

            # The wkt index should be the same in index_both and index_wkt
            assert index_both.column(&quot;geometry_wkt&quot;) == index_wkt.column(&quot;geometry&quot;)

            # The geoarrow index should be the same everywhere
&gt;           assert index_geoarrow_nostats.column(&quot;geometry&quot;) == index_geoarrow.column(
                &quot;geometry&quot;
            )
E           assert &lt;pyarrow.lib....  15.5\n    ]\n] == &lt;pyarrow.lib....  15.5\n    ]\n]
E
E             Use -v to get more diff

tests/test_dataset.py:175: AssertionError
=========================== short test summary info ============================
FAILED tests/test_compute.py::test_box - assert &lt;pyarrow.lib....  1,\n    3\n  ] == &lt;pyarrow.lib....  1,\n    3\n  ]
FAILED tests/test_compute.py::test_box_agg - AssertionError: assert &lt;pyarrow.Stru...&#x27;ymax&#x27;, 3.0)]&gt; == &lt;pyarrow.Stru...&#x27;y...
FAILED tests/test_dataset.py::test_geodataset_parquet_index_rowgroups - assert &lt;pyarrow.lib....  15.5\n    ]\n] == &lt;pyarrow.lib....  15.5\n    ]\n]
================= 3 failed, 73 passed, 11 deselected in 1.03s ==================</pre>
