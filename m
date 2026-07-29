From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: fix tests broken due to virtualenv update
Date: Wed, 29 Jul 2026 10:37:36 +0000
Message-ID: <546940.rc3673357716@nixpkgs.nixlore.dev>
In-Reply-To: <546940.rc3672444346@nixpkgs.nixlore.dev>
References: <546940@nixpkgs.nixlore.dev> <546940.rc3672444346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546940#discussion_r3673357716
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-export.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-export.nix
> @@ -18,7 +18,7 @@ buildPythonPackage rec {
>      owner = "python-poetry";
>      repo = "poetry-plugin-export";
>      tag = version;
> -    hash = "sha256-KsvkM4hjG+jrdPVauXYdc6E87Gp7srMg/mJHpWRjaEs=";
> +    hash = "sha256-JFP44lMmJyS55dvMtxKvqctJ2Dt1NUJ+V4un/FHkIWw=";

If I run a build (which fail) I get those logs :
```log
nom build .#poetryPlugins.poetry-plugin-export
this derivation will be built:
  /nix/store/9jx8nyp46d7wxczn16fzyypb2xggfnzj-python3.14-poetry-plugin-export-1.10.0.drv
poetry-plugin-export> building '/nix/store/9jx8nyp46d7wxczn16fzyypb2xggfnzj-python3.14-poetry-plugin-export-1.10.0.drv'
poetry-plugin-export> Sourcing python-remove-tests-dir-hook
poetry-plugin-export> Sourcing python-catch-conflicts-hook.sh
poetry-plugin-export> Sourcing python-remove-bin-bytecode-hook.sh
poetry-plugin-export> Sourcing pypa-build-hook
poetry-plugin-export> Using pypaBuildPhase
poetry-plugin-export> Sourcing python-runtime-deps-check-hook
poetry-plugin-export> Using pythonRuntimeDepsCheckHook
poetry-plugin-export> Sourcing pypa-install-hook
poetry-plugin-export> Using pypaInstallPhase
poetry-plugin-export> Sourcing python-imports-check-hook.sh
poetry-plugin-export> Using pythonImportsCheckPhase
poetry-plugin-export> Sourcing python-metadata-check-hook.sh
poetry-plugin-export> Using pythonMetadataCheckPhase
poetry-plugin-export> Sourcing python-namespaces-hook
poetry-plugin-export> Sourcing python-catch-conflicts-hook.sh
poetry-plugin-export> Sourcing pytest-check-hook
poetry-plugin-export> Using pytestCheckPhase
poetry-plugin-export> Running phase: unpackPhase
poetry-plugin-export> unpacking source archive /nix/store/8ybqw3jnqf8j28xiwvlz0h0n61g3ix3s-source
poetry-plugin-export> source root is source
poetry-plugin-export> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/types.py"
poetry-plugin-export> Running phase: patchPhase
poetry-plugin-export> Running phase: updateAutotoolsGnuConfigScriptsPhase
poetry-plugin-export> Running phase: configurePhase
poetry-plugin-export> no configure script, doing nothing
poetry-plugin-export> Running phase: buildPhase
poetry-plugin-export> Executing pypaBuildPhase
poetry-plugin-export> Creating a wheel...
poetry-plugin-export> pypa build flags: --no-isolation --outdir dist/ --wheel
poetry-plugin-export> * Getting build dependencies for wheel...
poetry-plugin-export> * Building wheel...
poetry-plugin-export> Successfully built poetry_plugin_export-1.9.0-py3-none-any.whl
poetry-plugin-export> Finished creating a wheel...
poetry-plugin-export> Finished executing pypaBuildPhase
poetry-plugin-export> Running phase: pythonRuntimeDepsCheckHook
poetry-plugin-export> Executing pythonRuntimeDepsCheck
poetry-plugin-export> Checking runtime dependencies for poetry_plugin_export-1.9.0-py3-none-any.whl
poetry-plugin-export> Finished executing pythonRuntimeDepsCheck
poetry-plugin-export> Running phase: installPhase
poetry-plugin-export> Executing pypaInstallPhase
poetry-plugin-export> Successfully installed poetry_plugin_export-1.9.0-py3-none-any.whl
poetry-plugin-export> Finished executing pypaInstallPhase
poetry-plugin-export> Running phase: pythonOutputDistPhase
poetry-plugin-export> Executing pythonOutputDistPhase
poetry-plugin-export> Finished executing pythonOutputDistPhase
poetry-plugin-export> Running phase: fixupPhase
poetry-plugin-export> shrinking RPATHs of ELF executables and libraries in /nix/store/w5jcxai2a2y1c0dba16mf1qjj0gs32fx-python3.14-poetry-plugin-export-1.10.0
poetry-plugin-export> checking for references to /build/ in /nix/store/w5jcxai2a2y1c0dba16mf1qjj0gs32fx-python3.14-poetry-plugin-export-1.10.0...
poetry-plugin-export> patching script interpreter paths in /nix/store/w5jcxai2a2y1c0dba16mf1qjj0gs32fx-python3.14-poetry-plugin-export-1.10.0
poetry-plugin-export> stripping (with command strip and flags -S -p) in  /nix/store/w5jcxai2a2y1c0dba16mf1qjj0gs32fx-python3.14-poetry-plugin-export-1.10.0/lib
poetry-plugin-export> shrinking RPATHs of ELF executables and libraries in /nix/store/gzj3lkbi27l8j81sn99rkd11b41asvcg-python3.14-poetry-plugin-export-1.10.0-dist
poetry-plugin-export> checking for references to /build/ in /nix/store/gzj3lkbi27l8j81sn99rkd11b41asvcg-python3.14-poetry-plugin-export-1.10.0-dist...
poetry-plugin-export> patching script interpreter paths in /nix/store/gzj3lkbi27l8j81sn99rkd11b41asvcg-python3.14-poetry-plugin-export-1.10.0-dist
poetry-plugin-export> Executing pythonRemoveTestsDir
poetry-plugin-export> Finished executing pythonRemoveTestsDir
poetry-plugin-export> Running phase: installCheckPhase
poetry-plugin-export> no Makefile or custom installCheckPhase, doing nothing
poetry-plugin-export> Running phase: pythonCatchConflictsPhase
poetry-plugin-export> Running phase: pythonRemoveBinBytecodePhase
poetry-plugin-export> Running phase: pythonImportsCheckPhase
poetry-plugin-export> Executing pythonImportsCheckPhase
poetry-plugin-export> Running phase: pythonMetadataCheckPhase
poetry-plugin-export> Executing pythonMetadataCheckPhase
poetry-plugin-export> The 'poetry-plugin-export' derivation has version '1.10.0' but .dist-info/METADATA specifies version '1.9.0'.
poetry-plugin-export> This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
poetry-plugin-export> Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
error: Cannot build '/nix/store/9jx8nyp46d7wxczn16fzyypb2xggfnzj-python3.14-poetry-plugin-export-1.10.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gzj3lkbi27l8j81sn99rkd11b41asvcg-python3.14-poetry-plugin-export-1.10.0-dist
         /nix/store/w5jcxai2a2y1c0dba16mf1qjj0gs32fx-python3.14-poetry-plugin-export-1.10.0
       Last 25 log lines:
       > Finished executing pypaInstallPhase
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/w5jcxai2a2y1c0dba16mf1qjj0gs32fx-python3.14-poetry-plugin-export-1.10.0
       > checking for references to /build/ in /nix/store/w5jcxai2a2y1c0dba16mf1qjj0gs32fx-python3.14-poetry-plugin-export-1.10.0...
       > patching script interpreter paths in /nix/store/w5jcxai2a2y1c0dba16mf1qjj0gs32fx-python3.14-poetry-plugin-export-1.10.0
       > stripping (with command strip and flags -S -p) in  /nix/store/w5jcxai2a2y1c0dba16mf1qjj0gs32fx-python3.14-poetry-plugin-export-1.10.0/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/gzj3lkbi27l8j81sn99rkd11b41asvcg-python3.14-poetry-plugin-export-1.10.0-dist
       > checking for references to /build/ in /nix/store/gzj3lkbi27l8j81sn99rkd11b41asvcg-python3.14-poetry-plugin-export-1.10.0-dist...
       > patching script interpreter paths in /nix/store/gzj3lkbi27l8j81sn99rkd11b41asvcg-python3.14-poetry-plugin-export-1.10.0-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Running phase: pythonMetadataCheckPhase
       > Executing pythonMetadataCheckPhase
       > The 'poetry-plugin-export' derivation has version '1.10.0' but .dist-info/METADATA specifies version '1.9.0'.
       > This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
       > Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
       For full logs, run:
         nix log /nix/store/9jx8nyp46d7wxczn16fzyypb2xggfnzj-python3.14-poetry-plugin-export-1.10.0.drv
┏━ 1 Errors: 
┃ error: Cannot build '/nix/store/9jx8nyp46d7wxczn16fzyypb2xggfnzj-python3.14-poetry-plugin-export-1.10.0.drv'.
┃        Reason: builder failed with exit code 1.
┃        Output paths:
┃          /nix/store/gzj3lkbi27l8j81sn99rkd11b41asvcg-python3.14-poetry-plugin-export-1.10.0-dist
┃          /nix/store/w5jcxai2a2y1c0dba16mf1qjj0gs32fx-python3.14-poetry-plugin-export-1.10.0
┃        Last 25 log lines:
┃        > Finished executing pypaInstallPhase
┃        > Running phase: pythonOutputDistPhase
┃        > Executing pythonOutputDistPhase
┃        > Finished executing pythonOutputDistPhase
┃        > Running phase: fixupPhase
┃        > shrinking RPATHs of ELF executables and libraries in /nix/store/w5jcxai2a2y1c0dba16mf1qjj0gs32fx-python3.14-poetry-plugin-export-1.10.0
┃        > checking for references to /build/ in /nix/store/w5jcxai2a2y1c0dba16mf1qjj0gs32fx-python3.14-poetry-plugin-export-1.10.0...
┃        > patching script interpreter paths in /nix/store/w5jcxai2a2y1c0dba16mf1qjj0gs32fx-python3.14-poetry-plugin-export-1.10.0
┃        > stripping (with command strip and flags -S -p) in  /nix/store/w5jcxai2a2y1c0dba16mf1qjj0gs32fx-python3.14-poetry-plugin-export-1.10.0/lib
┃        > shrinking RPATHs of ELF executables and libraries in /nix/store/gzj3lkbi27l8j81sn99rkd11b41asvcg-python3.14-poetry-plugin-export-1.10.0-dist
┃        > checking for references to /build/ in /nix/store/gzj3lkbi27l8j81sn99rkd11b41asvcg-python3.14-poetry-plugin-export-1.10.0-dist...
┃        > patching script interpreter paths in /nix/store/gzj3lkbi27l8j81sn99rkd11b41asvcg-python3.14-poetry-plugin-export-1.10.0-dist
┃        > Executing pythonRemoveTestsDir
┃        > Finished executing pythonRemoveTestsDir
┃        > Running phase: installCheckPhase
┃        > no Makefile or custom installCheckPhase, doing nothing
┃        > Running phase: pythonCatchConflictsPhase
┃        > Running phase: pythonRemoveBinBytecodePhase
┃        > Running phase: pythonImportsCheckPhase
┃        > Executing pythonImportsCheckPhase
┃        > Running phase: pythonMetadataCheckPhase
┃        > Executing pythonMetadataCheckPhase
┃        > The 'poetry-plugin-export' derivation has version '1.10.0' but .dist-info/METADATA specifies version '1.9.0'.
┃        > This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
┃        > Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
┃        For full logs, run:
┃          nix log /nix/store/9jx8nyp46d7wxczn16fzyypb2xggfnzj-python3.14-poetry-plugin-export-1.10.0.drv
┣━ Dependency Graph:
┃ ✔ python3.14-poetry-plugin-export-1.10.0 ⏱ 1s
┣━━━ Builds         
┗━ ∑ ⏵ 0 │ ✔ 1 │ ⏸ 0 │ ⚠ Exited with 1 errors reported by nix at 17:27:24 after 6s
```
Seems like we have a version mismatch.
and if I look at the drv file :
```bash
$ cat /nix/store/9jx8nyp46d7wxczn16fzyypb2xggfnzj-python3.14-poetry-plugin-export-1.10.0.drv
Derive([("dist","/nix/store/gzj3lkbi27l8j81sn99rkd11b41asvcg-python3.14-poetry-plugin-export-1.10.0-dist","",""),("out","/nix/store/w5jcxai2a2y1c0dba16mf1qjj0gs32fx-python3.14-poetry-plugin-export-1.10.0","","")],[("/nix/store/0w11ygi3088gqb97xnj3l7n248fjhj2h-source.drv",["out"]),("/nix/store/5vhdf2083d6mv7b3bk5nar488b4k6iqb-python-remove-tests-dir-hook.drv",["out"]),("/nix/store/6wrgadcwysbg87accf6yi83chryskf5a-python-output-dist-hook.drv",["out"]),("/nix/store/8bn42bpmny26qkxn5mr8bkb715jdg8is-python-remove-bin-bytecode-hook.drv",["out"]),("/nix/store/b8mvzx8sbianmbqsx3rvp5lr84gb9qqc-ensure-newer-sources-hook.drv",["out"]),("/nix/store/by9kv7ss32sxqbrffpbqqlqscn1rw7da-python-metadata-check-hook.sh.drv",["out"]),("/nix/store/cgv0avh8ygv67j4qhyc694fpi7n77rsf-python3.14-pytest-xdist-3.8.0.drv",["out"]),("/nix/store/fdafsbabfq42sqhr0xfjxlivfxklf2iv-python-catch-conflicts-hook.drv",["out"]),("/nix/store/fwxhb15adyxqw3nk5p0xkkmn43xjmbfc-python3.14-pytest-mock-3.15.1.drv",["out"]),("/nix/store/ihrm71vzfl7g7zd5f0hjpnfszkw1f1s7-python-namespaces-hook.sh.drv",["out"]),("/nix/store/l0m9vvaix3rr8swlknjylfqssx5x4vl9-bash-5.3p15.drv",["out"]),("/nix/store/llxsyh5drrczgkaa42p3452aqabgzb45-python3.14-poetry-core-2.4.0.drv",["out"]),("/nix/store/nwghdimdw629h5zfqx1ga8k7cd5m2ir0-python3.14-poetry-2.4.1.drv",["out"]),("/nix/store/par9hfzv41i0fzrb03zvqn45h2gpd8ng-python-runtime-deps-check-hook.sh.drv",["out"]),("/nix/store/pv70nn3iabmy7k71kisi25m5sywvy9zx-pytest-check-hook.drv",["out"]),("/nix/store/shi5m5365iswnajknfykdjf09c7hk3s3-python-imports-check-hook.sh.drv",["out"]),("/nix/store/w2kbzhcfx7q0x5c0pnyc5lvbhhg8hbq5-wrap-python-hook.drv",["out"]),("/nix/store/w524kim51l7w6hdqmpfppzbi5riljrdb-python3-3.14.6.drv",["out"]),("/nix/store/yd8x4mc2n2kjzqr8f7pvcc36d7wc4crs-stdenv-linux.drv",["out"]),("/nix/store/zky0pzczwlzbyp3946mvfmizlz9wjnv2-pypa-install-hook.drv",["out"]),("/nix/store/zzv6cmr8vsjy5n04r5wymib52y22349n-pypa-build-hook.sh.drv",["out"])],["/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh","/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"],"x86_64-linux","/nix/store/c9mv5v53f7vy3wd00ah0f77k509mzmn7-bash-5.3p15/bin/bash",["-e","/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh","/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"],[("LANG","C.UTF-8"),("__structuredAttrs",""),("buildInputs","/nix/store/xgy6cc9a8vyrd7w0dz713ack7c0w7v2f-python3.14-poetry-2.4.1"),("builder","/nix/store/c9mv5v53f7vy3wd00ah0f77k509mzmn7-bash-5.3p15/bin/bash"),("catchConflicts","1"),("cmakeFlags",""),("configureFlags",""),("depsBuildBuild",""),("depsBuildBuildPropagated",""),("depsBuildTarget",""),("depsBuildTargetPropagated",""),("depsHostHost",""),("depsHostHostPropagated",""),("depsTargetTarget",""),("depsTargetTargetPropagated",""),("disallowedReferences",""),("dist","/nix/store/gzj3lkbi27l8j81sn99rkd11b41asvcg-python3.14-poetry-plugin-export-1.10.0-dist"),("doCheck",""),("doInstallCheck","1"),("dontWrapPythonPrograms",""),("mesonFlags",""),("name","python3.14-poetry-plugin-export-1.10.0"),("nativeBuildInputs","/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6 /nix/store/2vgls2mqk8jvkg1if4pfqxd3ifllsni0-wrap-python-hook /nix/store/hram4qkpabkddz9nz96lnizschkcd42c-ensure-newer-sources-hook /nix/store/wxzv3j1qgsy1jn660w3bz7fx3lm1l5bc-python-remove-tests-dir-hook /nix/store/w5md362y93dai042c9mk8d2jjl4mrad8-python-catch-conflicts-hook /nix/store/fjf853mj2gx3gm4fpy9d5zc5grfr7z3q-python-remove-bin-bytecode-hook /nix/store/7psnm27yd0fdg7f1sc6fphpjhw72047d-pypa-build-hook.sh /nix/store/4yc6856g75fwjsr1aw06a4x7z8rvr3xq-python-runtime-deps-check-hook.sh /nix/store/aw2n0ha4p9z97km1axf18sgp22xaph48-pypa-install-hook /nix/store/3ibvarnzmzvv849sz10smwwd7535mw33-python-imports-check-hook.sh /nix/store/65xqqws58m64sl93iy61bxrhi6pdg9cj-python-metadata-check-hook.sh /nix/store/4wsr382c5y2jar5ahzkr252ym4d65wzi-python-namespaces-hook.sh /nix/store/hc6db8rblnjm8rywpg7n40lg58553g6m-python-output-dist-hook /nix/store/lik8dp07nhxvaqgia85zjzfc58scq8w8-python3.14-poetry-core-2.4.0 /nix/store/6lwa45c02gqz80z8gg6j4f071d6anp7c-python3.14-pytest-mock-3.15.1 /nix/store/gmxl7hcnbvrwi5js3rsskpxfj3wjiikr-python3.14-pytest-xdist-3.8.0 /nix/store/hkcmj5i4mvrzb1m6cjrby3z34971ciqv-pytest-check-hook"),("out","/nix/store/w5jcxai2a2y1c0dba16mf1qjj0gs32fx-python3.14-poetry-plugin-export-1.10.0"),("outputs","out dist"),("patches",""),("pname","poetry-plugin-export"),("postFixup","wrapPythonPrograms\n"),("propagatedBuildInputs","/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6"),("propagatedNativeBuildInputs",""),("src","/nix/store/8ybqw3jnqf8j28xiwvlz0h0n61g3ix3s-source"),("stdenv","/nix/store/sxx9r2badzg82107kiwwm9jmzlf52mdb-stdenv-linux"),("strictDeps","1"),("system","x86_64-linux"),("version","1.10.0")])
```
The src is at: `/nix/store/8ybqw3jnqf8j28xiwvlz0h0n61g3ix3s-source`
And in this I can see in the changelog that version 1.10.0 is not referenced.

My personal theory is that in the last update, the hash was forgotten, and because the hash did not change, Nix always used the old source one from the cache.
