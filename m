From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatcam-unstable: init at 0-unstable-2022-01-02
Date: Thu, 19 Feb 2026 10:40:42 +0000
Message-ID: <492050.c3926368547@nixpkgs.nixlore.dev>
In-Reply-To: <492050@nixpkgs.nixlore.dev>
References: <492050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492050#issuecomment-3926368547
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keeping track of bugs as I find them:

- Copper layers aren't visible unless editor mode is entered. Oddly enough, edge cuts and drill holes do not have this same issue. They can still be highlighted.
- Geometries also appear to not be visible.
- Managed to hit this when entering geometry editor:
```
WARNING: Traceback (most recent call last):
  File "/nix/store/pwahs19whn14gw1i762fkikk096xzmf8-flatcam-0-unstable-2022-01-02/lib/python3.13/site-packages/flatcam/appEditors/AppGeoEditor.py", line 1580, in get_pts
    for subo in o:
                ^
TypeError: 'DrawToolShape' object is not iterable

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/pwahs19whn14gw1i762fkikk096xzmf8-flatcam-0-unstable-2022-01-02/lib/python3.13/site-packages/flatcam/appEditors/AppGeoEditor.py", line 1580, in get_pts
    for subo in o:
                ^
TypeError: 'MultiPolygon' object is not iterable

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/pwahs19whn14gw1i762fkikk096xzmf8-flatcam-0-unstable-2022-01-02/lib/python3.13/site-packages/flatcam/app_Main.py", line 2402, in object2editor
    self.geo_editor.edit_fcgeometry(edited_object, multigeo_tool=multi_tool)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pwahs19whn14gw1i762fkikk096xzmf8-flatcam-0-unstable-2022-01-02/lib/python3.13/site-packages/flatcam/appEditors/AppGeoEditor.py", line 4717, in edit_fcgeometry
    self.add_shape(DrawToolShape(shape))
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pwahs19whn14gw1i762fkikk096xzmf8-flatcam-0-unstable-2022-01-02/lib/python3.13/site-packages/flatcam/appEditors/AppGeoEditor.py", line 3955, in add_shape
    self.storage.insert(shape)  # TODO: Check performance
    ~~~~~~~~~~~~~~~~~~~^^^^^^^
  File "/nix/store/pwahs19whn14gw1i762fkikk096xzmf8-flatcam-0-unstable-2022-01-02/lib/python3.13/site-packages/flatcam/camlib.py", line 8655, in insert
    super().insert(idx, obj)
    ~~~~~~~~~~~~~~^^^^^^^^^^
  File "/nix/store/pwahs19whn14gw1i762fkikk096xzmf8-flatcam-0-unstable-2022-01-02/lib/python3.13/site-packages/flatcam/camlib.py", line 8594, in insert
    for pt in self.get_points(obj):
              ~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/pwahs19whn14gw1i762fkikk096xzmf8-flatcam-0-unstable-2022-01-02/lib/python3.13/site-packages/flatcam/appEditors/AppGeoEditor.py", line 1588, in get_pts
    pts += DrawToolShape.get_pts(o.geo)
           ~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File "/nix/store/pwahs19whn14gw1i762fkikk096xzmf8-flatcam-0-unstable-2022-01-02/lib/python3.13/site-packages/flatcam/appEditors/AppGeoEditor.py", line 1601, in get_pts
    pts += list(o.simplify(DrawToolShape.tolerance).coords)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/cwd563dgqf5r4aghdkpzyp8rvcz9zj7q-python3.13-shapely-2.1.2/lib/python3.13/site-packages/shapely/geometry/base.py", line 1033, in coords
    raise NotImplementedError(
    ...<2 lines>...
    )
NotImplementedError: Sub-geometries may have coordinate sequences, but multi-part geometries do not
/nix/store/pwahs19whn14gw1i762fkikk096xzmf8-flatcam-0-unstable-2022-01-02/lib/python3.13/site-packages/flatcam/assets/linux/.flatcam-beta-wrapped: line 5:  7855 Aborted                    (core dumped) python3 $python_script_path/FlatCAM.py $*
```
- This error also occurs when trying to generate geometries.
