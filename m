From: "haykh" <haykh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/blender: openvdb python module not available
Date: Mon, 14 Sep 2026 21:54:04 +0000
Message-ID: <447287.c5671331376@nixpkgs.nixlore.dev>
In-Reply-To: <447287@nixpkgs.nixlore.dev>
References: <447287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447287#issuecomment-5671331376
X-GitHub-Login: haykh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as a workaround while this is implemented upstream, you may define an overlay to compile with python openvdb:

```nix
(
  final: prev:
  let
    py = final.python313Packages;
    openvdbWithPython = prev.openvdb.overrideAttrs (old: {
      nativeBuildInputs = old.nativeBuildInputs ++ [ py.nanobind ];
      cmakeFlags = old.cmakeFlags ++ [
        "-DOPENVDB_BUILD_PYTHON_MODULE=ON"
        "-DUSE_NUMPY=ON"
        "-DOPENVDB_PYTHON_WRAP_ALL_GRID_TYPES=ON"
        "-Dnanobind_DIR=${py.nanobind}/${py.python.sitePackages}/nanobind/cmake"
      ];
    });
  in
  {
    blender = (prev.blender.override { openvdb = openvdbWithPython; }).overrideAttrs (old: {
      pythonPath = old.pythonPath ++ [ openvdbWithPython ];
    });
  }
)
```

this will compile both openvdb and Blender from source, so this will take some time.
