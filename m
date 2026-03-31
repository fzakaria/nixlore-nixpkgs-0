From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nglview: fix build
Date: Tue, 31 Mar 2026 09:53:17 +0000
Message-ID: <502634.c4161368949@nixpkgs.nixlore.dev>
In-Reply-To: <502634@nixpkgs.nixlore.dev>
References: <502634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502634#issuecomment-4161368949
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Guelakais Did you find the time to look at it?

Two Points to this:
## Some python dependencys where missing (and aren't available in the `nixpkgs` package repository):
- parmed
- pytraj
- simpletraj
-
## The state of the package.json
The package.json itsels seems to be buggy. Even Iv you fix it manually to produce a working `yarn.lock` - which is needet to build the `nglview-js-assets` correctly, the package.json needs to be fixed.

I think the Python dependencies can be included in the PR. I'm not so sure about the other part, which is easily possible. This is what I've come up with:

```nix
{
  lib,
  stdenv,
  buildPythonPackage,
  fetchFromGitHub,
  fetchYarnDeps,
  yarnConfigHook,
  yarnBuildHook,
  yarnInstallHook,
  notebook,
  ipywidgets,
  ipykernel,
  nodejs,
  numpy,
  jupyter-packaging,
  jupyter-core,
  jupyterlab,
  notebook-shim,
  setuptools-scm,
  writableTmpDirAsHomeHook,
  mock,
  pillow,
  pythonRelaxDepsHook,
  pytestCheckHook,
  corepack,
  traitlets,
  ase,

}:
let
  p-version = "4.0.1";
  js_version = "4.0";

  src = fetchFromGitHub {
    owner = "nglviewer";
    repo = "nglview";
    tag = "v${p-version}";
    hash = "sha256-aALscqvXGLK/qWtGFeLZi4GoivXt0uLLehQrigxhnSE=";
  };

  nglview-js-assets = stdenv.mkDerivation {
    pname = "nglview-js-widgets";
    version = js_version;

    nativeBuildInputs = [
      yarnConfigHook
      yarnBuildHook
      yarnInstallHook
      jupyter-core
      jupyterlab
      nodejs
      corepack
      writableTmpDirAsHomeHook
    ];

    src = "${src}/js";

    preBuild = ''
      export HOME=$TMPDIR
      export NODE_PATH=$PWD/node_modules
    '';

    preConfigurePhase = ''
      export HOME=$TMPDIR
    '';

    postPatch = ''
      cp ${./yarn.lock} yarn.lock
      chmod +w yarn.lock
    '';

    yarnOfflineCache = fetchYarnDeps {
      yarnLock = ./yarn.lock;
      hash = "sha256-OMbs/ryJhqUaI6lNXxd+RUG1uIPBz060UHnxfBMzTJ8=";
    };
  };
in
buildPythonPackage rec {
  pname = "nglview";
  version = p-version;
  pyproject = true;

  inherit src;

  build-system = [
    nodejs
    jupyter-packaging
    jupyter-core
    notebook-shim
    setuptools-scm
    writableTmpDirAsHomeHook
    pythonRelaxDepsHook
  ];

  dependencies = [
    notebook
    ipywidgets
    ipykernel
    numpy
    traitlets
    nglview-js-assets
  ];

  pythonRelaxDeps = [ "numpy" ];

  pythonImportsCheck = [ "nglview" ];

  nativeCheckInputs = [
    pytestCheckHook
    mock
    pillow
    ase
  ];

  disabledTests = [
    "test_show_schrodinger"
    "test_movie_maker"
    "test_existing_js_files"
  ];

  meta = {
    description = "IPython/Jupyter widget to interactively view molecular structures and trajectories";
    homepage = "https://github.com/nglviewer/nglview";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ guelakais ];
  };
}
```
