From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: set pname and version
Date: Sun, 01 Feb 2026 21:48:03 +0000
Message-ID: <486003.c3832119113@nixpkgs.nixlore.dev>
In-Reply-To: <486003@nixpkgs.nixlore.dev>
References: <486003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486003#issuecomment-3832119113
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
nix eval --impure --expr "let
  pkgs = import ./. {};

  inherit (pkgs) lib;

  pred = hattr: let
      h = traverse hattr;
    in
      lib.hasAttr \"pname\" h
      && lib.hasAttr \"version\" h;

  traverse = attrpath:
    lib.lists.foldl
      (attrs: name: if lib.hasAttr name attrs then attrs.\${name} else { })
      pkgs
      (lib.splitString \".\" attrpath);
  in
  (builtins.filter pred [ $(         \
    cat issue-485742-description.txt \
    | grep "Hook$"                   \
    | grep -Po "(\w|[.])+"           \
    | xargs -i echo "\"{}\""         \
    | tr '\n' ' '                    \
  )]) " --json
```

```
[
  "__flattenIncludeHackHook",
  "addBinToPathHook",
  "autoPatchcilHook",
  "autoPatchelfHook",
  "autoreconfHook",
  "breakpointHook",
  "bsdSetupHook",
  "ctestCheckHook",
  "cudaPackages.markForCudatoolkitRootHook",
  "cudaPackages.setupCudaHook",
  "dartHooks.dartBuildHook",
  "dartHooks.dartConfigHook",
  "dartHooks.dartFixupHook",
  "dartHooks.dartInstallHook",
  "darwin.autoSignDarwinBinariesHook",
  "darwin.xcodeProjectCheckHook",
  "dieHook",
  "dotnetCorePackages.autoPatchcilHook",
  "dotnetCorePackages.nugetPackageHook",
  "ensureNewerSourcesForZipFilesHook",
  "gitSetupHook",
  "gogUnpackHook",
  "hareHook",
  "kdePackages.wrapQtAppsHook",
  "libcosmicAppHook",
  "libsForQt5.qt5.wrapQtAppsHook",
  "libsForQt5.wrapQtAppsHook",
  "lua51Packages.luarocksCheckHook",
  "lua52Packages.luarocksCheckHook",
  "lua53Packages.luarocksCheckHook",
  "lua54Packages.luarocksCheckHook",
  "luaPackages.luarocksCheckHook",
  "luajitPackages.luarocksCheckHook",
  "memcachedTestHook",
  "mesonEmulatorHook",
  "mpiCheckPhaseHook",
  "npmHooks.npmBuildHook",
  "npmHooks.npmConfigHook",
  "npmHooks.npmInstallHook",
  "octavePackages.writeRequiredOctavePackagesHook",
  "patchPpdFilesHook",
  "plasma5Packages.qt5.wrapQtAppsHook",
  "plasma5Packages.wrapQtAppsHook",
  "postgresqlTestHook",
  "python313Packages.condaInstallHook",
  "python313Packages.condaUnpackHook",
  "python313Packages.eggBuildHook",
  "python313Packages.eggInstallHook",
  "python313Packages.eggUnpackHook",
  "python313Packages.pipBuildHook",
  "python313Packages.pipInstallHook",
  "python313Packages.pypaBuildHook",
  "python313Packages.pypaInstallHook",
  "python313Packages.pytest7CheckHook",
  "python313Packages.pytest8_3CheckHook",
  "python313Packages.pytestCheckHook",
  "python313Packages.pythonCatchConflictsHook",
  "python313Packages.pythonImportsCheckHook",
  "python313Packages.pythonNamespacesHook",
  "python313Packages.pythonOutputDistHook",
  "python313Packages.pythonRecompileBytecodeHook",
  "python313Packages.pythonRelaxDepsHook",
  "python313Packages.pythonRemoveBinBytecodeHook",
  "python313Packages.pythonRemoveTestsDirHook",
  "python313Packages.pythonRuntimeDepsCheckHook",
  "python313Packages.setuptoolsBuildHook",
  "python313Packages.sphinxHook",
  "python313Packages.unittestCheckHook",
  "python313Packages.venvShellHook",
  "python313Packages.wheelUnpackHook",
  "python314Packages.condaInstallHook",
  "python314Packages.condaUnpackHook",
  "python314Packages.eggBuildHook",
  "python314Packages.eggInstallHook",
  "python314Packages.eggUnpackHook",
  "python314Packages.pipBuildHook",
  "python314Packages.pipInstallHook",
  "python314Packages.pypaBuildHook",
  "python314Packages.pypaInstallHook",
  "python314Packages.pytest7CheckHook",
  "python314Packages.pytest8_3CheckHook",
  "python314Packages.pytestCheckHook",
  "python314Packages.pythonCatchConflictsHook",
  "python314Packages.pythonImportsCheckHook",
  "python314Packages.pythonNamespacesHook",
  "python314Packages.pythonOutputDistHook",
  "python314Packages.pythonRecompileBytecodeHook",
  "python314Packages.pythonRelaxDepsHook",
  "python314Packages.pythonRemoveBinBytecodeHook",
  "python314Packages.pythonRemoveTestsDirHook",
  "python314Packages.pythonRuntimeDepsCheckHook",
  "python314Packages.setuptoolsBuildHook",
  "python314Packages.sphinxHook",
  "python314Packages.unittestCheckHook",
  "python314Packages.venvShellHook",
  "python314Packages.wheelUnpackHook",
  "qt5.wrapQtAppsHook",
  "qt6.wrapQtAppsHook",
  "qt6Packages.wrapQtAppsHook",
  "redisTestHook",
  "sphinxHook",
  "stripJavaArchivesHook",
  "tclPackages.tclPackageHook",
  "udevCheckHook",
  "updateAutotoolsGnuConfigScriptsHook",
  "versionCheckHook",
  "wafHook",
  "wrapGAppsNoGuiHook",
  "wrapGNUstepAppsHook",
  "writableTmpDirAsHomeHook",
  "xcbuildHook",
  "xorg.wrapWithXFileSearchPathHook",
  "yarnBuildHook",
  "yarnConfigHook",
  "yarnInstallHook"
]
```
