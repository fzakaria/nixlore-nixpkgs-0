From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.columnize: unbreak, disable bulk updates
Date: Fri, 14 Aug 2026 20:47:20 +0000
Message-ID: <552772.c5298021588@nixpkgs.nixlore.dev>
In-Reply-To: <552772@nixpkgs.nixlore.dev>
References: <552772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552772#issuecomment-5298021588
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552772`
Commit: `03a1b0ddc4a94368e309b12b8006d6bd25a3c5ff`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- sasview

  :white_check_mark: 6 packages built:

- python313Packages.columnize
- python313Packages.sasdata
- python313Packages.sasmodels
- python314Packages.columnize
- python314Packages.sasdata
- python314Packages.sasmodels

---
### `aarch64-linux`

  :x: 1 package failed to build:

- sasview

  :white_check_mark: 6 packages built:

- python313Packages.columnize
- python313Packages.sasdata
- python313Packages.sasmodels
- python314Packages.columnize
- python314Packages.sasdata
- python314Packages.sasmodels

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- sasview

  :white_check_mark: 6 packages built:

- python313Packages.columnize
- python313Packages.sasdata
- python313Packages.sasmodels
- python314Packages.columnize
- python314Packages.sasdata
- python314Packages.sasmodels

---

sasview
<pre>  File &quot;/nix/store/f65aslp7280p1acj9v6x4nj35xa1hpb8-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/build.py&quot;, line 58, in build_wheel
    return os.path.basename(next(builder.build(directory=wheel_directory, versions=[&quot;standard&quot;])))
                            ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/f65aslp7280p1acj9v6x4nj35xa1hpb8-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/plugin/interface.py&quot;, line 157, in build
    artifact = version_api[version](directory, **build_data)
  File &quot;/nix/store/f65aslp7280p1acj9v6x4nj35xa1hpb8-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 529, in build_standard
    record = archive.add_file(included_file)
  File &quot;/nix/store/f65aslp7280p1acj9v6x4nj35xa1hpb8-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 135, in add_file
    with open(included_file.path, &quot;rb&quot;) as in_file, self.zf.open(zip_info, &quot;w&quot;) as out_file:
                                                    ~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/f65aslp7280p1acj9v6x4nj35xa1hpb8-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 82, in open
    raise ValueError(message)
ValueError: A second file is being added to the wheel archive at the same path: `sas/example_data/README.txt`.

The most likely cause of this is an entry in the `tool.hatch.build.targets.wheel.force-include` table. See: https://hatch.pypa.io/1.8/config/build/#forced-inclusion

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---

sasview
<pre>  File &quot;/nix/store/w2p9rdz0mig8z3qsfljsnps1ly9f0rfk-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/build.py&quot;, line 58, in build_wheel
    return os.path.basename(next(builder.build(directory=wheel_directory, versions=[&quot;standard&quot;])))
                            ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/w2p9rdz0mig8z3qsfljsnps1ly9f0rfk-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/plugin/interface.py&quot;, line 157, in build
    artifact = version_api[version](directory, **build_data)
  File &quot;/nix/store/w2p9rdz0mig8z3qsfljsnps1ly9f0rfk-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 529, in build_standard
    record = archive.add_file(included_file)
  File &quot;/nix/store/w2p9rdz0mig8z3qsfljsnps1ly9f0rfk-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 135, in add_file
    with open(included_file.path, &quot;rb&quot;) as in_file, self.zf.open(zip_info, &quot;w&quot;) as out_file:
                                                    ~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/w2p9rdz0mig8z3qsfljsnps1ly9f0rfk-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 82, in open
    raise ValueError(message)
ValueError: A second file is being added to the wheel archive at the same path: `sas/example_data/README.txt`.

The most likely cause of this is an entry in the `tool.hatch.build.targets.wheel.force-include` table. See: https://hatch.pypa.io/1.8/config/build/#forced-inclusion

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
