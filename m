From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keymap-drawer: runtime dependency not satisfied
Date: Sat, 30 Aug 2025 16:59:24 +0000
Message-ID: <438386.c3239402734@nixpkgs.nixlore.dev>
In-Reply-To: <438386@nixpkgs.nixlore.dev>
References: <438386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438386#issuecomment-3239402734
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report!

Without something like https://github.com/NixOS/nixpkgs/issues/438368, it isn't always easy to notice when a package breaks due to changes in its dependency packages.

I would've _eventually_ spotted it when bumping the flake inputs https://github.com/MattSturgeon/Glove80-Config; in fact I can see the build failure in the [CI logs](https://github.com/MattSturgeon/glove80-config/actions/runs/17342509144/job/49238302100?pr=24#step:5:256) for my latest update PR.

#### Investigation

`tree-sitter` was bumped 0.24.0 -> 0.25.0 in https://github.com/NixOS/nixpkgs/pull/431074/commits/d1f7e12d7e2f58912ccb44bb19c8cb83591ee89a, and 0.25.0 -> 0.25.1 in https://github.com/NixOS/nixpkgs/pull/431280 and its no longer within the required version range [specified by upstream](https://github.com/caksoylar/keymap-drawer/blob/v0.22.1/pyproject.toml#L15) (`tree-sitter ~= 0.24.0`).

The build failure _was_ [spotted](https://github.com/NixOS/nixpkgs/pull/431074#issuecomment-3171945318) by @mweinelt in the original PR, however it is standard practice to merge into `staging` with the intention of fixing leaf packages later (or letting their maintainers do so).

The build failure was _also_ spotted by nixpkgs-review in the second update (https://github.com/NixOS/nixpkgs/pull/431280#issuecomment-3217440063), however I suspect @GaetanLepage noticed the failure was already on `master` so was justified in ignoring it... Based on that nixpkgs-review run, the `tree-sitter` update also broke up to ~100 other packages.

#### Potential solution

Relaxing the version requirement fixes the build, but we should also check whether upstream specified that exact version for a reason or are just being conservative with their version ranges. cc @caksoylar

nixpkgs patch
```diff
diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
index 3591f44588fb..5f460977c06f 100644
--- a/pkgs/development/python-modules/keymap-drawer/default.nix
+++ b/pkgs/development/python-modules/keymap-drawer/default.nix
@@ -36,6 +36,7 @@ buildPythonPackage {
   build-system = [ poetry-core ];
 
   pythonRelaxDeps = [
+    "tree-sitter"
     "tree-sitter-devicetree"
   ];
 
```
Package override
```nix
pkgs.keymap-drawer.overrideAttrs (old: {
  pythonRelaxDeps = old.pythonRelaxDeps ++ [
    "tree-sitter"
  ];
})
```
The [0.25.0 changelog](https://github.com/tree-sitter/py-tree-sitter/releases/tag/v0.25.0) has a few removals. The [0.25.1 changelog](https://github.com/tree-sitter/py-tree-sitter/releases/tag/v0.25.1) is pretty benign.

~~I'm _guessing_ that if it builds and runs the `--version` check ok then it should be compatible.~~ When I get chance I'll also test it out against https://github.com/MattSturgeon/Glove80-Config and see if it still behaves as expected there. _EDIT: it doesn't, see below._

#### Edit:

In my initial testing it seems like `keymap-drawer` in fact **does not** work correctly when using `tree-sitter` 0.25.1:

[CI logs](https://github.com/MattSturgeon/glove80-config/actions/runs/17346245711/job/49246608178#step:5:252):
```
  File "/nix/store/xgj7cc30l1vyqpzb68r5mzr2fg0wa47p-python3.13-keymap-drawer-0.22.1/bin/.keymap-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/xgj7cc30l1vyqpzb68r5mzr2fg0wa47p-python3.13-keymap-drawer-0.22.1/lib/python3.13/site-packages/keymap_drawer/__main__.py", line 283, in main
    parse(args, config)
    ~~~~~^^^^^^^^^^^^^^
  File "/nix/store/xgj7cc30l1vyqpzb68r5mzr2fg0wa47p-python3.13-keymap-drawer-0.22.1/lib/python3.13/site-packages/keymap_drawer/__main__.py", line 106, in parse
    ).parse(args.zmk_keymap)
      ~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/xgj7cc30l1vyqpzb68r5mzr2fg0wa47p-python3.13-keymap-drawer-0.22.1/lib/python3.13/site-packages/keymap_drawer/parse/parse.py", line 194, in parse
    layout, keymap_data = self._parse(in_buf.read(), in_buf.name)
                          ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xgj7cc30l1vyqpzb68r5mzr2fg0wa47p-python3.13-keymap-drawer-0.22.1/lib/python3.13/site-packages/keymap_drawer/parse/zmk.py", line 279, in _parse
    dts = DeviceTree(
        in_str,
    ...<3 lines>...
        additional_includes=self.cfg.zmk_additional_includes,
    )
  File "/nix/store/xgj7cc30l1vyqpzb68r5mzr2fg0wa47p-python3.13-keymap-drawer-0.22.1/lib/python3.13/site-packages/keymap_drawer/dts.py", line 143, in __init__
    self.root_nodes = self._find_root_ts_nodes(tree)
                      ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/xgj7cc30l1vyqpzb68r5mzr2fg0wa47p-python3.13-keymap-drawer-0.22.1/lib/python3.13/site-packages/keymap_drawer/dts.py", line 160, in _find_root_ts_nodes
    .captures(tree.root_node)
     ^^^^^^^^
AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
- Drawing all layers
Traceback (most recent call last):
  File "/nix/store/xgj7cc30l1vyqpzb68r5mzr2fg0wa47p-python3.13-keymap-drawer-0.22.1/bin/.keymap-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/xgj7cc30l1vyqpzb68r5mzr2fg0wa47p-python3.13-keymap-drawer-0.22.1/lib/python3.13/site-packages/keymap_drawer/__main__.py", line 281, in main
    draw(args, config)
    ~~~~^^^^^^^^^^^^^^
  File "/nix/store/xgj7cc30l1vyqpzb68r5mzr2fg0wa47p-python3.13-keymap-drawer-0.22.1/lib/python3.13/site-packages/keymap_drawer/__main__.py", line 35, in draw
    yaml_data = _merge_keymaps(yaml_data, yaml.safe_load(yaml_arg))
  File "/nix/store/xgj7cc30l1vyqpzb68r5mzr2fg0wa47p-python3.13-keymap-drawer-0.22.1/lib/python3.13/site-packages/keymap_drawer/__main__.py", line 24, in _merge_keymaps
    "layout": base.get("layout", {}) or new.get("layout", {}),  # override layout
                                        ^^^^^^^
AttributeError: 'NoneType' object has no attribute 'get'
Error: cannot get keys of !!null, keys only works for maps and arrays
```
I've opened an issue upstream regarding tree-sitter 0.25+ support: https://github.com/caksoylar/keymap-drawer/issues/183

---

_Aside: I wonder if I can represent something like this in a `passthru` test or an `installCheckPhase`?_
