From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] cq-editor: init at 0.7.0
Date: Sun, 08 Feb 2026 18:44:45 +0000
Message-ID: <486070.c3867913923@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070#issuecomment-3867913923
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qbisi, #486359 is actually somewhat of a problem - [upstream cadquery still depends on ocp 7.8.1](https://github.com/CadQuery/cadquery/blob/2517f4eb6a3802bf883c37aa7291acb84336ab84/environment.yml#L7). Just like the [AUR](https://aur.archlinux.org/packages/python-ocp#comment-1043216) package, this would put us ahead of upstream ([cadquery PR for OCP 7.9](https://github.com/CadQuery/cadquery/pull/1946)), causing cadquery to fail during import:
```python
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: cadquery
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1023, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/c9a9nfvg92z13qji291byqsli4nx7y00-python3.13-cadquery-2.6.1/lib/python3.13/site-packages/cadquery/__init__.py", line 11, in <module>
    from .occ_impl.shapes import (
    ...<9 lines>...
    )
  File "/nix/store/c9a9nfvg92z13qji291byqsli4nx7y00-python3.13-cadquery-2.6.1/lib/python3.13/site-packages/cadquery/occ_impl/shapes.py", line 359, in <module>
    ta.TopAbs_VERTEX: TopoDS.Vertex_s,
                      ^^^^^^^^^^^^^^^
AttributeError: module 'OCP.TopoDS.TopoDS' has no attribute 'Vertex_s'. Did you mean: 'Vertex'?
building '/nix/store/b48hpx9hcg999bnpfj0v3wcyan3nls9x-python3-3.13.11-env.drv'...
created 966 symlinks in user environment
Traceback (most recent call last):
  File "/home/cjshearer/repos/nixpkgs/./pkgs/development/python-modules/cadquery/test.py", line 12, in <module>
    from cadquery.fig import Figure
  File "/nix/store/9xik2vvx6bl2byw7gcs89gsbd07sh092-python3-3.13.11-env/lib/python3.13/site-packages/cadquery/__init__.py", line 11, in <module>
    from .occ_impl.shapes import (
    ...<9 lines>...
    )
  File "/nix/store/9xik2vvx6bl2byw7gcs89gsbd07sh092-python3-3.13.11-env/lib/python3.13/site-packages/cadquery/occ_impl/shapes.py", line 359, in <module>
    ta.TopAbs_VERTEX: TopoDS.Vertex_s,
                      ^^^^^^^^^^^^^^^
AttributeError: module 'OCP.TopoDS.TopoDS' has no attribute 'Vertex_s'. Did you mean: 'Vertex'?
```
</details

I'll have to override opencascade's version in cadquery-ocp and stick with 7.8.1.2.
