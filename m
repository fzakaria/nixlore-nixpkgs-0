From: "chemonke" <chemonke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.biopandas
Date: Mon, 24 Aug 2026 19:45:03 +0000
Message-ID: <556178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556178
X-GitHub-Login: chemonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build the package on any system architecture.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/341637753

### Relevant log output
```console

=================================== FAILURES ===================================
________________________________ test_defaults _________________________________

    def test_defaults():
        TESTDATA_1t48 = str(TEST_DATA.joinpath("1t48.cif"))
        p1t48 = PandasMmcif()
        p1t48.read_mmcif(TESTDATA_1t48)
        expect_res = [
            "M",
            "E",
            "M",
            "E",
            "K",
            "E",
            "F",
            "E",
            "Q",
            "I",
            "D",
            "K",
            "S",
            "G",
            "S",
            "W",
            "A",
            "A",
            "I",
            "Y",
            "Q",
            "D",
            "I",
            "R",
            "H",
            "E",
            "A",
            "S",
            "D",
            "F",
            "P",
            "C",
            "R",
            "V",
            "A",
            "K",
            "L",
            "P",
            "K",
            "N",
            "K",
            "N",
            "R",
            "N",
            "R",
            "Y",
            "R",
            "D",
            "V",
            "S",
            "P",
            "F",
            "D",
            "H",
            "S",
            "R",
            "I",
            "K",
            "L",
            "H",
            "Q",
            "E",
            "D",
            "N",
            "D",
            "Y",
            "I",
            "N",
            "A",
            "S",
            "L",
            "I",
            "K",
            "M",
            "E",
            "E",
            "A",
            "Q",
            "R",
            "S",
            "Y",
            "I",
            "L",
            "T",
            "Q",
            "G",
            "P",
            "L",
            "P",
            "N",
            "T",
            "C",
            "G",
            "H",
            "F",
            "W",
            "E",
            "M",
            "V",
            "W",
            "E",
            "Q",
            "K",
            "S",
            "R",
            "G",
            "V",
            "V",
            "M",
            "L",
            "N",
            "R",
            "V",
            "M",
            "E",
            "K",
            "G",
            "S",
            "L",
            "K",
            "C",
            "A",
            "Q",
            "Y",
            "W",
            "P",
            "Q",
            "K",
            "E",
            "E",
            "K",
            "E",
            "M",
            "I",
            "F",
            "E",
            "D",
            "T",
            "N",
            "L",
            "K",
            "L",
            "T",
            "L",
            "I",
            "S",
            "E",
            "D",
            "I",
            "K",
            "S",
            "Y",
            "Y",
            "T",
            "V",
            "R",
            "Q",
            "L",
            "E",
            "L",
            "E",
            "N",
            "L",
            "T",
            "T",
            "Q",
            "E",
            "T",
            "R",
            "E",
            "I",
            "L",
            "H",
            "F",
            "H",
            "Y",
            "T",
            "T",
            "W",
            "P",
            "D",
            "F",
            "G",
            "V",
            "P",
            "E",
            "S",
            "P",
            "A",
            "S",
            "F",
            "L",
            "N",
            "F",
            "L",
            "F",
            "K",
            "V",
            "R",
            "E",
            "S",
            "G",
            "S",
            "L",
            "S",
            "P",
            "E",
            "H",
            "G",
            "P",
            "V",
            "V",
            "V",
            "H",
            "C",
            "S",
            "A",
            "G",
            "I",
            "G",
            "R",
            "S",
            "G",
            "T",
            "F",
            "C",
            "L",
            "A",
            "D",
            "T",
            "C",
            "L",
            "L",
            "L",
            "M",
            "D",
            "K",
            "R",
            "K",
            "D",
            "P",
            "S",
            "S",
            "V",
            "D",
            "I",
            "K",
            "K",
            "V",
            "L",
            "L",
            "E",
            "M",
            "R",
            "K",
            "F",
            "R",
            "M",
            "G",
            "L",
            "I",
            "Q",
            "T",
            "A",
            "D",
            "Q",
            "L",
            "R",
            "F",
            "S",
            "Y",
            "L",
            "A",
            "V",
            "I",
            "E",
            "G",
            "A",
            "K",
            "F",
            "I",
            "M",
        ]
    
        transl = p1t48.amino3to1()
        expect_chain = ["A" for _ in range(transl.shape[0])]
        got_chain = list(transl["auth_asym_id"].values)
        got_res = list(transl["auth_comp_id"].values)
    
        assert expect_chain == got_chain
>       assert expect_res == got_res
E       AssertionError: assert ['M', 'E', 'M...'K', 'E', ...] == ['M', 'M', 'M...'M', 'M', ...]
E         
E         At index 1 diff: 'E' != 'M'
E         Right contains 2022 more items, first extra item: 'A'
E         Use -v to get more diff

tests/mmcif/test_amino3to1.py:317: AssertionError
________________________________ test_sameindex ________________________________

    def test_sameindex():
        TESTDATA_1t48 = str(TEST_DATA.joinpath("1t48.cif"))
        p1t48 = PandasMmcif()
        p1t48.read_mmcif(TESTDATA_1t48)
        p1t48.df["ATOM"].index = np.zeros(p1t48.df["ATOM"].shape[0], dtype=int)
    
        expect_res = [
            "M",
            "E",
            "M",
            "E",
            "K",
            "E",
            "F",
            "E",
            "Q",
            "I",
            "D",
            "K",
            "S",
            "G",
            "S",
            "W",
            "A",
            "A",
            "I",
            "Y",
            "Q",
            "D",
            "I",
            "R",
            "H",
            "E",
            "A",
            "S",
            "D",
            "F",
            "P",
            "C",
            "R",
            "V",
            "A",
            "K",
            "L",
            "P",
            "K",
            "N",
            "K",
            "N",
            "R",
            "N",
            "R",
            "Y",
            "R",
            "D",
            "V",
            "S",
            "P",
            "F",
            "D",
            "H",
            "S",
            "R",
            "I",
            "K",
            "L",
            "H",
            "Q",
            "E",
            "D",
            "N",
            "D",
            "Y",
            "I",
            "N",
            "A",
            "S",
            "L",
            "I",
            "K",
            "M",
            "E",
            "E",
            "A",
            "Q",
            "R",
            "S",
            "Y",
            "I",
            "L",
            "T",
            "Q",
            "G",
            "P",
            "L",
            "P",
            "N",
            "T",
            "C",
            "G",
            "H",
            "F",
            "W",
            "E",
            "M",
            "V",
            "W",
            "E",
            "Q",
            "K",
            "S",
            "R",
            "G",
            "V",
            "V",
            "M",
            "L",
            "N",
            "R",
            "V",
            "M",
            "E",
            "K",
            "G",
            "S",
            "L",
            "K",
            "C",
            "A",
            "Q",
            "Y",
            "W",
            "P",
            "Q",
            "K",
            "E",
            "E",
            "K",
            "E",
            "M",
            "I",
            "F",
            "E",
            "D",
            "T",
            "N",
            "L",
            "K",
            "L",
            "T",
            "L",
            "I",
            "S",
            "E",
            "D",
            "I",
            "K",
            "S",
            "Y",
            "Y",
            "T",
            "V",
            "R",
            "Q",
            "L",
            "E",
            "L",
            "E",
            "N",
            "L",
            "T",
            "T",
            "Q",
            "E",
            "T",
            "R",
            "E",
            "I",
            "L",
            "H",
            "F",
            "H",
            "Y",
            "T",
            "T",
            "W",
            "P",
            "D",
            "F",
            "G",
            "V",
            "P",
            "E",
            "S",
            "P",
            "A",
            "S",
            "F",
            "L",
            "N",
            "F",
            "L",
            "F",
            "K",
            "V",
            "R",
            "E",
            "S",
            "G",
            "S",
            "L",
            "S",
            "P",
            "E",
            "H",
            "G",
            "P",
            "V",
            "V",
            "V",
            "H",
            "C",
            "S",
            "A",
            "G",
            "I",
            "G",
            "R",
            "S",
            "G",
            "T",
            "F",
            "C",
            "L",
            "A",
            "D",
            "T",
            "C",
            "L",
            "L",
            "L",
            "M",
            "D",
            "K",
            "R",
            "K",
            "D",
            "P",
            "S",
            "S",
            "V",
            "D",
            "I",
            "K",
            "K",
            "V",
            "L",
            "L",
            "E",
            "M",
            "R",
            "K",
            "F",
            "R",
            "M",
            "G",
            "L",
            "I",
            "Q",
            "T",
            "A",
            "D",
            "Q",
            "L",
            "R",
            "F",
            "S",
            "Y",
            "L",
            "A",
            "V",
            "I",
            "E",
            "G",
            "A",
            "K",
            "F",
            "I",
            "M",
        ]
        transl = p1t48.amino3to1()
        expect_chain = ["A" for _ in range(transl.shape[0])]
        got_chain = list(transl["auth_asym_id"].values)
        got_res = list(transl["auth_comp_id"].values)
    
        assert expect_chain == got_chain
>       assert expect_res == got_res
E       AssertionError: assert ['M', 'E', 'M...'K', 'E', ...] == ['M', 'M', 'M...'M', 'M', ...]
E         
E         At index 1 diff: 'E' != 'M'
E         Right contains 2022 more items, first extra item: 'A'
E         Use -v to get more diff

tests/mmcif/test_amino3to1.py:616: AssertionError
_______________________________ test_multichain ________________________________

    def test_multichain():
        TESTDATA_5mtn = str(TEST_DATA.joinpath("5mtn_multichain.cif"))
        mtn = PandasMmcif()
        mtn.read_mmcif(TESTDATA_5mtn)
        expect_res_a = [
            "S",
            "L",
            "E",
            "P",
            "E",
            "P",
            "W",
            "F",
            "F",
            "K",
            "N",
            "L",
            "S",
            "R",
            "K",
            "D",
            "A",
            "E",
            "R",
            "Q",
            "L",
            "L",
            "A",
            "P",
            "G",
            "N",
            "T",
            "H",
            "G",
            "S",
            "F",
            "L",
            "I",
            "R",
            "E",
            "S",
            "E",
            "S",
            "T",
            "A",
            "G",
            "S",
            "F",
            "S",
            "L",
            "S",
            "V",
            "R",
            "D",
            "F",
            "D",
            "Q",
            "G",
            "E",
            "V",
            "V",
            "K",
            "H",
            "Y",
            "K",
            "I",
            "R",
            "N",
            "L",
            "D",
            "N",
            "G",
            "G",
            "F",
            "Y",
            "I",
            "S",
            "P",
            "R",
            "I",
            "T",
            "F",
            "P",
            "G",
            "L",
            "H",
            "E",
            "L",
            "V",
            "R",
            "H",
            "Y",
            "T",
        ]
        expect_res_b = [
            "S",
            "V",
            "S",
            "S",
            "V",
            "P",
            "T",
            "K",
            "L",
            "E",
            "V",
            "V",
            "A",
            "A",
            "T",
            "P",
            "T",
            "S",
            "L",
            "L",
            "I",
            "S",
            "W",
            "D",
            "A",
            "P",
            "A",
            "V",
            "T",
            "V",
            "V",
            "Y",
            "Y",
            "L",
            "I",
            "T",
            "Y",
            "G",
            "E",
            "T",
            "G",
            "S",
            "P",
            "W",
            "P",
            "G",
            "G",
            "Q",
            "A",
            "F",
            "E",
            "V",
            "P",
            "G",
            "S",
            "K",
            "S",
            "T",
            "A",
            "T",
            "I",
            "S",
            "G",
            "L",
            "K",
            "P",
            "G",
            "V",
            "D",
            "Y",
            "T",
            "I",
            "T",
            "V",
            "Y",
            "A",
            "H",
            "R",
            "S",
            "S",
            "Y",
            "G",
            "Y",
            "S",
            "E",
            "N",
            "P",
            "I",
            "S",
            "I",
            "N",
            "Y",
            "R",
            "T",
        ]
    
        transl = mtn.amino3to1()
    
        expect_chain = ["A" for _ in range(88)] + ["B" for _ in range(94)]
        got_chain = list(transl["auth_asym_id"].values)
    
        got_res_a = list(
            transl.loc[transl["auth_asym_id"] == "A", "auth_comp_id"].values
        )
        got_res_b = list(
            transl.loc[transl["auth_asym_id"] == "B", "auth_comp_id"].values
        )
    
>       assert expect_chain == got_chain
E       AssertionError: assert ['A', 'A', 'A...'A', 'A', ...] == ['A', 'A', 'A...'A', 'A', ...]
E         
E         At index 88 diff: 'B' != 'A'
E         Right contains 1242 more items, first extra item: 'A'
E         Use -v to get more diff

tests/mmcif/test_amino3to1.py:822: AssertionError
________________________ test_pdb_with_insertion_codes _________________________

    def test_pdb_with_insertion_codes():
        PDB_2D7T_PATH = str(TEST_DATA.joinpath("2d7t.cif"))
    
        ppdb = PandasMmcif().read_mmcif(PDB_2D7T_PATH)
        sequence = ppdb.amino3to1()
>       assert "".join(sequence[50:60]["auth_comp_id"].values) == "INPKSGDTNY"
E       AssertionError: assert 'SSSSSGGGGA' == 'INPKSGDTNY'
E         
E         - INPKSGDTNY
E         + SSSSSGGGGA

tests/mmcif/test_amino3to1.py:832: AssertionError
______________________________ test__construct_df ______________________________

    def test__construct_df():
        """Test pandas dataframe construction"""
        ppdb = PandasMmcif()
        dfs = ppdb._construct_df(three_eiy)
        # assert set(dfs.keys()) == {"OTHERS", "ATOM", "ANISOU", "HETATM"}
        # Currently don't parse OTHERS records as I'm not sure where they're located in mmCIF files
        assert set(dfs.keys()) == {"ATOM", "ANISOU", "HETATM"}
        assert set(dfs["ATOM"].columns) == set(ATOM_DF_COLUMNS)
        assert set(dfs["HETATM"].columns) == set(ATOM_DF_COLUMNS)
        assert set(dfs["ANISOU"].columns) == set(ANISOU_DF_COLUMNS)
        exp = pd.Series(
            [
                52.73,
                2.527,
                54.656,
                -1.667,
                "A",
                "N",
                "SER",
                2,
                "ATOM",
                1,
                None,
                "A",
                "N",
                "SER",
                1,
                "23",
                1.0,
                "None",
                1,
                None,
                "N",
            ],
            index=[
                "B_iso_or_equiv",
                "Cartn_x",
                "Cartn_y",
                "Cartn_z",
                "auth_asym_id",
                "auth_atom_id",
                "auth_comp_id",
                "auth_seq_id",
                "group_PDB",
                "id",
                "label_alt_id",
                "label_asym_id",
                "label_atom_id",
                "label_comp_id",
                "label_entity_id",
                "label_seq_id",
                "occupancy",
                "pdbx_PDB_ins_code",
                "pdbx_PDB_model_num",
                "pdbx_formal_charge",
                "type_symbol",
            ],
        )
        # There's some weird behaviour here I can't quite figure out.
        # Comparing the two series fails on exp.label_alt_id and exp.pdbx_formal_charge
        # However, if I compare these values directly, they are equal.
        # assert exp.equals(dfs["ATOM"].loc[0, :])
        for k, v in exp.items():
>           assert dfs["ATOM"].loc[0, :][k] == v, k
E           AssertionError: label_alt_id
E           assert nan == None

tests/mmcif/test_read_mmcif.py:242: AssertionError
______________________________ test_impute_hetatm ______________________________

self = Index(['atom_name', 'element_symbol'], dtype='str'), key = 1

    def get_loc(self, key):
        """
        Get integer location, slice or boolean mask for requested label.
    
        Parameters
        ----------
        key : label
            The key to check its location if it is present in the index.
    
        Returns
        -------
        int if unique index, slice if monotonic index, else mask
            Integer location, slice or boolean mask.
    
        See Also
        --------
        Index.get_slice_bound : Calculate slice bound that corresponds to
            given label.
        Index.get_indexer : Computes indexer and mask for new index given
            the current index.
        Index.get_non_unique : Returns indexer and masks for new index given
            the current index.
        Index.get_indexer_for : Returns an indexer even when non-unique.
    
        Examples
        --------
        >>> unique_index = pd.Index(list("abc"))
        >>> unique_index.get_loc("b")
        1
    
        >>> monotonic_index = pd.Index(list("abbc"))
        >>> monotonic_index.get_loc("b")
        slice(1, 3, None)
    
        >>> non_monotonic_index = pd.Index(list("abcb"))
        >>> non_monotonic_index.get_loc("b")
        array([False,  True, False,  True])
        """
        casted_key = self._maybe_cast_indexer(key)
        try:
>           return self._engine.get_loc(casted_key)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/indexes/base.py:3641: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
pandas/_libs/index.pyx:168: in pandas._libs.index.IndexEngine.get_loc
    ???
pandas/_libs/index.pyx:176: in pandas._libs.index.IndexEngine.get_loc
    ???
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

>   ???
E   KeyError: 1

pandas/_libs/index.pyx:583: KeyError

The above exception was the direct cause of the following exception:

    def test_impute_hetatm():
>       new = ppdb.impute_element(records=["HETATM"])
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/pdb/test_impute.py:28: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
biopandas/pdb/pandas_pdb.py:260: in impute_element
    t[sec]["element_symbol"] = t[sec][["atom_name", "element_symbol"]].apply(
/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/frame.py:12437: in apply
    return op.apply().__finalize__(self, method="apply")
           ^^^^^^^^^^
/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/apply.py:1015: in apply
    return self.apply_standard()
           ^^^^^^^^^^^^^^^^^^^^^
/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/apply.py:1167: in apply_standard
    results, res_index = self.apply_series_generator()
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/apply.py:1183: in apply_series_generator
    results[i] = self.func(v, *self.args, **self.kwargs)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
biopandas/pdb/pandas_pdb.py:261: in <lambda>
    lambda x: x[0][1] if len(x[1]) == 3 else x[0][0], axis=1
                             ^^^^
/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/series.py:959: in __getitem__
    return self._get_value(key)
           ^^^^^^^^^^^^^^^^^^^^
/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/series.py:1046: in _get_value
    loc = self.index.get_loc(label)
          ^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = Index(['atom_name', 'element_symbol'], dtype='str'), key = 1

    def get_loc(self, key):
        """
        Get integer location, slice or boolean mask for requested label.
    
        Parameters
        ----------
        key : label
            The key to check its location if it is present in the index.
    
        Returns
        -------
        int if unique index, slice if monotonic index, else mask
            Integer location, slice or boolean mask.
    
        See Also
        --------
        Index.get_slice_bound : Calculate slice bound that corresponds to
            given label.
        Index.get_indexer : Computes indexer and mask for new index given
            the current index.
        Index.get_non_unique : Returns indexer and masks for new index given
            the current index.
        Index.get_indexer_for : Returns an indexer even when non-unique.
    
        Examples
        --------
        >>> unique_index = pd.Index(list("abc"))
        >>> unique_index.get_loc("b")
        1
    
        >>> monotonic_index = pd.Index(list("abbc"))
        >>> monotonic_index.get_loc("b")
        slice(1, 3, None)
    
        >>> non_monotonic_index = pd.Index(list("abcb"))
        >>> non_monotonic_index.get_loc("b")
        array([False,  True, False,  True])
        """
        casted_key = self._maybe_cast_indexer(key)
        try:
            return self._engine.get_loc(casted_key)
        except KeyError as err:
            if isinstance(casted_key, slice) or (
                isinstance(casted_key, abc.Iterable)
                and any(isinstance(x, slice) for x in casted_key)
            ):
                raise InvalidIndexError(key) from err
>           raise KeyError(key) from err
E           KeyError: 1

/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/indexes/base.py:3648: KeyError
_______________________________ test_impute_atom _______________________________

self = Index(['atom_name', 'element_symbol'], dtype='str'), key = 1

    def get_loc(self, key):
        """
        Get integer location, slice or boolean mask for requested label.
    
        Parameters
        ----------
        key : label
            The key to check its location if it is present in the index.
    
        Returns
        -------
        int if unique index, slice if monotonic index, else mask
            Integer location, slice or boolean mask.
    
        See Also
        --------
        Index.get_slice_bound : Calculate slice bound that corresponds to
            given label.
        Index.get_indexer : Computes indexer and mask for new index given
            the current index.
        Index.get_non_unique : Returns indexer and masks for new index given
            the current index.
        Index.get_indexer_for : Returns an indexer even when non-unique.
    
        Examples
        --------
        >>> unique_index = pd.Index(list("abc"))
        >>> unique_index.get_loc("b")
        1
    
        >>> monotonic_index = pd.Index(list("abbc"))
        >>> monotonic_index.get_loc("b")
        slice(1, 3, None)
    
        >>> non_monotonic_index = pd.Index(list("abcb"))
        >>> non_monotonic_index.get_loc("b")
        array([False,  True, False,  True])
        """
        casted_key = self._maybe_cast_indexer(key)
        try:
>           return self._engine.get_loc(casted_key)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/indexes/base.py:3641: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
pandas/_libs/index.pyx:168: in pandas._libs.index.IndexEngine.get_loc
    ???
pandas/_libs/index.pyx:176: in pandas._libs.index.IndexEngine.get_loc
    ???
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

>   ???
E   KeyError: 1

pandas/_libs/index.pyx:583: KeyError

The above exception was the direct cause of the following exception:

    def test_impute_atom():
>       new = ppdb.impute_element(records=["ATOM"])
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/pdb/test_impute.py:36: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
biopandas/pdb/pandas_pdb.py:260: in impute_element
    t[sec]["element_symbol"] = t[sec][["atom_name", "element_symbol"]].apply(
/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/frame.py:12437: in apply
    return op.apply().__finalize__(self, method="apply")
           ^^^^^^^^^^
/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/apply.py:1015: in apply
    return self.apply_standard()
           ^^^^^^^^^^^^^^^^^^^^^
/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/apply.py:1167: in apply_standard
    results, res_index = self.apply_series_generator()
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/apply.py:1183: in apply_series_generator
    results[i] = self.func(v, *self.args, **self.kwargs)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
biopandas/pdb/pandas_pdb.py:261: in <lambda>
    lambda x: x[0][1] if len(x[1]) == 3 else x[0][0], axis=1
                             ^^^^
/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/series.py:959: in __getitem__
    return self._get_value(key)
           ^^^^^^^^^^^^^^^^^^^^
/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/series.py:1046: in _get_value
    loc = self.index.get_loc(label)
          ^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = Index(['atom_name', 'element_symbol'], dtype='str'), key = 1

    def get_loc(self, key):
        """
        Get integer location, slice or boolean mask for requested label.
    
        Parameters
        ----------
        key : label
            The key to check its location if it is present in the index.
    
        Returns
        -------
        int if unique index, slice if monotonic index, else mask
            Integer location, slice or boolean mask.
    
        See Also
        --------
        Index.get_slice_bound : Calculate slice bound that corresponds to
            given label.
        Index.get_indexer : Computes indexer and mask for new index given
            the current index.
        Index.get_non_unique : Returns indexer and masks for new index given
            the current index.
        Index.get_indexer_for : Returns an indexer even when non-unique.
    
        Examples
        --------
        >>> unique_index = pd.Index(list("abc"))
        >>> unique_index.get_loc("b")
        1
    
        >>> monotonic_index = pd.Index(list("abbc"))
        >>> monotonic_index.get_loc("b")
        slice(1, 3, None)
    
        >>> non_monotonic_index = pd.Index(list("abcb"))
        >>> non_monotonic_index.get_loc("b")
        array([False,  True, False,  True])
        """
        casted_key = self._maybe_cast_indexer(key)
        try:
            return self._engine.get_loc(casted_key)
        except KeyError as err:
            if isinstance(casted_key, slice) or (
                isinstance(casted_key, abc.Iterable)
                and any(isinstance(x, slice) for x in casted_key)
            ):
                raise InvalidIndexError(key) from err
>           raise KeyError(key) from err
E           KeyError: 1

/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/indexes/base.py:3648: KeyError
_____________________________ test_impute_default ______________________________

self = Index(['atom_name', 'element_symbol'], dtype='str'), key = 1

    def get_loc(self, key):
        """
        Get integer location, slice or boolean mask for requested label.
    
        Parameters
        ----------
        key : label
            The key to check its location if it is present in the index.
    
        Returns
        -------
        int if unique index, slice if monotonic index, else mask
            Integer location, slice or boolean mask.
    
        See Also
        --------
        Index.get_slice_bound : Calculate slice bound that corresponds to
            given label.
        Index.get_indexer : Computes indexer and mask for new index given
            the current index.
        Index.get_non_unique : Returns indexer and masks for new index given
            the current index.
        Index.get_indexer_for : Returns an indexer even when non-unique.
    
        Examples
        --------
        >>> unique_index = pd.Index(list("abc"))
        >>> unique_index.get_loc("b")
        1
    
        >>> monotonic_index = pd.Index(list("abbc"))
        >>> monotonic_index.get_loc("b")
        slice(1, 3, None)
    
        >>> non_monotonic_index = pd.Index(list("abcb"))
        >>> non_monotonic_index.get_loc("b")
        array([False,  True, False,  True])
        """
        casted_key = self._maybe_cast_indexer(key)
        try:
>           return self._engine.get_loc(casted_key)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/indexes/base.py:3641: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
pandas/_libs/index.pyx:168: in pandas._libs.index.IndexEngine.get_loc
    ???
pandas/_libs/index.pyx:176: in pandas._libs.index.IndexEngine.get_loc
    ???
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

>   ???
E   KeyError: 1

pandas/_libs/index.pyx:583: KeyError

The above exception was the direct cause of the following exception:

    def test_impute_default():
        assert ppdb.df["ATOM"]["element_symbol"][1] == ""
        assert ppdb.df["HETATM"]["element_symbol"][1] == ""
>       new = ppdb.impute_element()
              ^^^^^^^^^^^^^^^^^^^^^

tests/pdb/test_impute.py:46: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
biopandas/pdb/pandas_pdb.py:260: in impute_element
    t[sec]["element_symbol"] = t[sec][["atom_name", "element_symbol"]].apply(
/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/frame.py:12437: in apply
    return op.apply().__finalize__(self, method="apply")
           ^^^^^^^^^^
/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/apply.py:1015: in apply
    return self.apply_standard()
           ^^^^^^^^^^^^^^^^^^^^^
/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/apply.py:1167: in apply_standard
    results, res_index = self.apply_series_generator()
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/apply.py:1183: in apply_series_generator
    results[i] = self.func(v, *self.args, **self.kwargs)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
biopandas/pdb/pandas_pdb.py:261: in <lambda>
    lambda x: x[0][1] if len(x[1]) == 3 else x[0][0], axis=1
                             ^^^^
/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/series.py:959: in __getitem__
    return self._get_value(key)
           ^^^^^^^^^^^^^^^^^^^^
/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/series.py:1046: in _get_value
    loc = self.index.get_loc(label)
          ^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = Index(['atom_name', 'element_symbol'], dtype='str'), key = 1

    def get_loc(self, key):
        """
        Get integer location, slice or boolean mask for requested label.
    
        Parameters
        ----------
        key : label
            The key to check its location if it is present in the index.
    
        Returns
        -------
        int if unique index, slice if monotonic index, else mask
            Integer location, slice or boolean mask.
    
        See Also
        --------
        Index.get_slice_bound : Calculate slice bound that corresponds to
            given label.
        Index.get_indexer : Computes indexer and mask for new index given
            the current index.
        Index.get_non_unique : Returns indexer and masks for new index given
            the current index.
        Index.get_indexer_for : Returns an indexer even when non-unique.
    
        Examples
        --------
        >>> unique_index = pd.Index(list("abc"))
        >>> unique_index.get_loc("b")
        1
    
        >>> monotonic_index = pd.Index(list("abbc"))
        >>> monotonic_index.get_loc("b")
        slice(1, 3, None)
    
        >>> non_monotonic_index = pd.Index(list("abcb"))
        >>> non_monotonic_index.get_loc("b")
        array([False,  True, False,  True])
        """
        casted_key = self._maybe_cast_indexer(key)
        try:
            return self._engine.get_loc(casted_key)
        except KeyError as err:
            if isinstance(casted_key, slice) or (
                isinstance(casted_key, abc.Iterable)
                and any(isinstance(x, slice) for x in casted_key)
            ):
                raise InvalidIndexError(key) from err
>           raise KeyError(key) from err
E           KeyError: 1

/nix/store/psc7fpjrxxvgcvk1k475sr51qpxyh72j-python3.13-pandas-3.0.4/lib/python3.13/site-packages/pandas/core/indexes/base.py:3648: KeyError
=============================== warnings summary ===============================
tests/mmcif/test_distance.py::test_deprecated_str_arg
  /build/source/biopandas/mmcif/pandas_mmcif.py:515: DeprecationWarning: Using a string as `records` argument is deprecated and will not be supported in future versions. Please use a tuple or other iterable instead
    warnings.warn(

tests/mmcif/test_read_mmcif.py::test_get_df
  /build/source/biopandas/mmcif/pandas_mmcif.py:322: DeprecationWarning: Using a string as `records` argument is deprecated and will not be supported in future versions. Please use a tuple or other iterable instead
    warnings.warn(

tests/mmtf/test_distance.py::test_deprecated_str_arg
  /build/source/biopandas/mmtf/pandas_mmtf.py:276: DeprecationWarning: Using a string as `records` argument is deprecated and will not be supported in future versions. Please use a tuple or other iterable instead
    warnings.warn(

tests/mmtf/test_read_mmtf.py::test__read_mmtf_gz
  /build/source/tests/mmtf/test_read_mmtf.py:87: ChainedAssignmentError: A value is being set on a copy of a DataFrame or Series through chained assignment using an inplace method.
  Such inplace method never works to update the original DataFrame or Series, because the intermediate object on which we are setting values always behaves as a copy (due to Copy-on-Write).
  
  For example, when doing 'df[col].method(value, inplace=True)', try using 'df.method({col: value}, inplace=True)' instead, to perform the operation inplace on the original object, or try to avoid an inplace operation using 'df[col] = df[col].method(value)'.
  
  See the documentation for a more detailed explanation: https://pandas.pydata.org/pandas-docs/stable/user_guide/copy_on_write.html
    pmmtf.df["ATOM"].alt_loc.replace("\x00", "", inplace=True)

tests/mmtf/test_read_mmtf.py::test__read_mmtf_gz
  /build/source/tests/mmtf/test_read_mmtf.py:88: ChainedAssignmentError: A value is being set on a copy of a DataFrame or Series through chained assignment using an inplace method.
  Such inplace method never works to update the original DataFrame or Series, because the intermediate object on which we are setting values always behaves as a copy (due to Copy-on-Write).
  
  For example, when doing 'df[col].method(value, inplace=True)', try using 'df.method({col: value}, inplace=True)' instead, to perform the operation inplace on the original object, or try to avoid an inplace operation using 'df[col] = df[col].method(value)'.
  
  See the documentation for a more detailed explanation: https://pandas.pydata.org/pandas-docs/stable/user_guide/copy_on_write.html
    pmmtf.df["HETATM"].alt_loc.replace("\x00", "", inplace=True)

tests/pdb/test_distance.py::test_deprecated_str_arg
  /build/source/biopandas/pdb/pandas_pdb.py:643: DeprecationWarning: Using a string as `records` argument is deprecated and will not be supported in future versions. Please use a tuple or other iterable instead
    warnings.warn(

tests/pdb/test_read_pdb.py::test_get_df
  /build/source/biopandas/pdb/pandas_pdb.py:217: DeprecationWarning: Using a string as `records` argument is deprecated and will not be supported in future versions. Please use a tuple or other iterable instead
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/mmcif/test_amino3to1.py::test_defaults - AssertionError: assert ['M', 'E', 'M...'K', 'E', ...] == ['M', 'M', 'M...'M...
FAILED tests/mmcif/test_amino3to1.py::test_sameindex - AssertionError: assert ['M', 'E', 'M...'K', 'E', ...] == ['M', 'M', 'M...'M...
FAILED tests/mmcif/test_amino3to1.py::test_multichain - AssertionError: assert ['A', 'A', 'A...'A', 'A', ...] == ['A', 'A', 'A...'A...
FAILED tests/mmcif/test_amino3to1.py::test_pdb_with_insertion_codes - AssertionError: assert 'SSSSSGGGGA' == 'INPKSGDTNY'
FAILED tests/mmcif/test_read_mmcif.py::test__construct_df - AssertionError: label_alt_id
FAILED tests/pdb/test_impute.py::test_impute_hetatm - KeyError: 1
FAILED tests/pdb/test_impute.py::test_impute_atom - KeyError: 1
FAILED tests/pdb/test_impute.py::test_impute_default - KeyError: 1
===== 8 failed, 88 passed, 7 deselected, 14 xfailed, 7 warnings in 15.67s ======
```
### Additional context

Issue created for the sake of discovery.

Build failure should be caused by the introduction of pandas 3.0 in nixpkgs, as described here https://github.com/NixOS/nixpkgs/pull/521225#issuecomment-4585868369

Upstream PR with the pandas 3.0 fix was merged just now. https://github.com/BioPandas/biopandas/pull/157

Will verify the build tomorrow and then remove the numpy replacefail patch if everything works.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.41, NixOS, 26.11 (Zokor), 26.11.20260802.6438090`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/2a2yjwdqfc0hrfhjpx5fny4fl5fmdgbx-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/556178
