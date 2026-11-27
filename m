From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [26.11] magic-wormhole: 0.24.0 -> 0.25.0
Date: Fri, 27 Nov 2026 09:30:02 +0000
Message-ID: <594039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594039
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backport of #593586 #593787

https://github.com/magic-wormhole/magic-wormhole/compare/refs/tags/0.24.0...refs/tags/0.25.0
https://github.com/magic-wormhole/magic-wormhole/blob/refs/tags/0.25.0/NEWS.md

fix unstable hash caused by export-subst

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594039 --additional-package nixosTests.magic-wormhole-mailbox-server`
Commit: `49d5e2c9f05c9078ce69412d40aab2d28385cf86`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- git-annex-metadata-gui
- python313Packages.git-annex-adapter
- python314Packages.git-annex-adapter

  ✅ 1 test built:

- nixosTests.magic-wormhole-mailbox-server

  ✅ 10 packages built:

- gnome-keysign
- datalad
- magic-wormhole
- git-annex (haskellPackages.git-annex)
- python313Packages.datalad
- python314Packages.datalad
- python314Packages.heudiconv
- python314Packages.magic-wormhole
- python313Packages.heudiconv
- python313Packages.magic-wormhole

---

python313Packages.git-annex-adapter
<pre>                    exc.stdout, exc.stderr = process.communicate()
                else:
                    # POSIX _communicate already populated the output so
                    # far into the TimeoutExpired exception.
                    process.wait()
                raise
            except:  # Including KeyboardInterrupt, communicate handled that.
                process.kill()
                # We don&#x27;t call process.wait() as .__exit__ does that for us.
                raise
            retcode = process.poll()
            if check and retcode:
&gt;               raise CalledProcessError(retcode, process.args,
                                         output=stdout, stderr=stderr)
E               subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/6simhpf9rgwsj4liv3b4czs2mpg4na95-git-annex-10.20260901/bin/git-annex&#x27;, &#x27;init&#x27;)&#x27; returned non-zero exit status 1.

/nix/store/mfgf8il6inzz4fk90aq1zjha52mn0mjl-python3-3.13.18/lib/python3.13/subprocess.py:578: CalledProcessError
=========================== short test summary info ============================
FAILED tests/test_init_annex.py::TestInitAnnexOnEmptyDir::test_init_annex_raises - subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/6simhpf9rgwsj4liv3b4cz...
============ 1 failed, 20 passed, 1 skipped, 5 deselected in 3.28s =============</pre>

python314Packages.git-annex-adapter
<pre>                    exc.stdout, exc.stderr = process.communicate()
                else:
                    # POSIX _communicate already populated the output so
                    # far into the TimeoutExpired exception.
                    process.wait()
                raise
            except:  # Including KeyboardInterrupt, communicate handled that.
                process.kill()
                # We don&#x27;t call process.wait() as .__exit__ does that for us.
                raise
            retcode = process.poll()
            if check and retcode:
&gt;               raise CalledProcessError(retcode, process.args,
                                         output=stdout, stderr=stderr)
E               subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/6simhpf9rgwsj4liv3b4czs2mpg4na95-git-annex-10.20260901/bin/git-annex&#x27;, &#x27;init&#x27;)&#x27; returned non-zero exit status 1.

/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/subprocess.py:578: CalledProcessError
=========================== short test summary info ============================
FAILED tests/test_init_annex.py::TestInitAnnexOnEmptyDir::test_init_annex_raises - subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/6simhpf9rgwsj4liv3b4cz...
============ 1 failed, 20 passed, 1 skipped, 5 deselected in 3.25s =============</pre>

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594039
base-commit: 3b74cc5c8ed75a76aaf5a1dda3994318c0870113
