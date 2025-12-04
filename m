From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: 0.14.0 -> 0.14.1
Date: Thu, 04 Dec 2025 07:06:28 +0000
Message-ID: <467536.c3610613462@nixpkgs.nixlore.dev>
In-Reply-To: <467536@nixpkgs.nixlore.dev>
References: <467536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467536#issuecomment-3610613462
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage @drupol @kanashimia I am not able to build typst 0.14.1 on aarch64-darwin.
```logs
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/dri4xdb49xlpzfrmk2afvfvzmxd66a5g-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Skipping local dependency: typst
Skipping local dependency: typst-cli
Skipping local dependency: typst-docs
Skipping local dependency: typst-eval
Skipping local dependency: typst-fuzz
Skipping local dependency: typst-html
Skipping local dependency: typst-ide
Skipping local dependency: typst-kit
Skipping local dependency: typst-layout
Skipping local dependency: typst-library
Skipping local dependency: typst-macros
Skipping local dependency: typst-pdf
Skipping local dependency: typst-realize
Skipping local dependency: typst-render
Skipping local dependency: typst-svg
Skipping local dependency: typst-syntax
Skipping local dependency: typst-tests
Skipping local dependency: typst-timing
Skipping local dependency: typst-utils
Fetching https://github.com/typst/typst-dev-assets#03addcfb64f3f95209464a521e6aa49645bd271a -> git/03addcfb64f3f95209464a521e6aa49645bd271a
Initialized empty Git repository in /nix/store/dirg10d31cg71rzzs0s3v4qh13ndvlip-typst-0.14.1-vendor-staging/git/03addcfb64f3f95209464a521e6aa49645bd271a/.git/
fatal: unable to access 'https://github.com/typst/typst-dev-assets/': Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access 'https://github.com/typst/typst-dev-assets/': Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access 'https://github.com/typst/typst-dev-assets/': Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 03addcfb64f3f95209464a521e6aa49645bd271a from https://github.com/typst/typst-dev-assets.
Traceback (most recent call last):
  File [35m"/nix/store/v007ac9m8zj5a15s4n3lpdavn5z1vbdw-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util"[0m, line [35m349[0m, in [35m<module>[0m
    [31mmain[0m[1;31m()[0m
    [31m~~~~[0m[1;31m^^[0m
  File [35m"/nix/store/v007ac9m8zj5a15s4n3lpdavn5z1vbdw-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util"[0m, line [35m345[0m, in [35mmain[0m
    [31msubcommand_func[0m[1;31m()[0m
    [31m~~~~~~~~~~~~~~~[0m[1;31m^^[0m
  File [35m"/nix/store/v007ac9m8zj5a15s4n3lpdavn5z1vbdw-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util"[0m, line [35m336[0m, in [35m<lambda>[0m
    "create-vendor-staging": lambda: [31mcreate_vendor_staging[0m[1;31m(lockfile_path=Path(sys.argv[2]), out_dir=Path(sys.argv[3]))[0m,
                                     [31m~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"/nix/store/v007ac9m8zj5a15s4n3lpdavn5z1vbdw-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util"[0m, line [35m159[0m, in [35mcreate_vendor_staging[0m
    [31mdownload_git_tree[0m[1;31m(url, git_sha_rev, out_dir)[0m
    [31m~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"/nix/store/v007ac9m8zj5a15s4n3lpdavn5z1vbdw-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util"[0m, line [35m98[0m, in [35mdownload_git_tree[0m
    [31msubprocess.check_output[0m[1;31m(cmd)[0m
    [31m~~~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^[0m
  File [35m"/nix/store/lyhg534npjs5ynj4pp4liwkvnqp1qqg0-python3-3.13.9-env/lib/python3.13/subprocess.py"[0m, line [35m472[0m, in [35mcheck_output[0m
    return [31mrun[0m[1;31m(*popenargs, stdout=PIPE, timeout=timeout, check=True,[0m
           [31m~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
               [1;31m**kwargs)[0m.stdout
               [1;31m^^^^^^^^^[0m
  File [35m"/nix/store/lyhg534npjs5ynj4pp4liwkvnqp1qqg0-python3-3.13.9-env/lib/python3.13/subprocess.py"[0m, line [35m577[0m, in [35mrun[0m
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
[1;35msubprocess.CalledProcessError[0m: [35mCommand '['nix-prefetch-git', '--builder', '--quiet', '--fetch-submodules', '--url', 'https://github.com/typst/typst-dev-assets', '--rev', '03addcfb64f3f95209464a521e6aa49645bd271a', '--out', '/nix/store/dirg10d31cg71rzzs0s3v4qh13ndvlip-typst-0.14.1-vendor-staging/git/03addcfb64f3f95209464a521e6aa49645bd271a']' returned non-zero exit status 1.[0m

```
