From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-annex: build against filepath-bytestring instead of file-io
Date: Thu, 04 Jun 2026 14:28:25 +0000
Message-ID: <527916.c4623089653@nixpkgs.nixlore.dev>
In-Reply-To: <527916@nixpkgs.nixlore.dev>
References: <527916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527916#issuecomment-4623089653
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527916`
Commit: `07837352f51a52eb452de4e87181a0a3bd7021e1`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- git-annex-metadata-gui
- git-annex-metadata-gui.dist
- python313Packages.git-annex-adapter
- python313Packages.git-annex-adapter.dist
- python314Packages.git-annex-adapter
- python314Packages.git-annex-adapter.dist

  :white_check_mark: 18 packages built:

- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- datalad.dist (python313Packages.datalad.dist)
- git-annex (haskellPackages.git-annex)
- git-annex.doc (haskellPackages.git-annex.doc)
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python314Packages.datalad
- python314Packages.datalad-gooey
- python314Packages.datalad-gooey.dist
- python314Packages.datalad-next
- python314Packages.datalad-next.dist
- python314Packages.datalad.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist

---

Error logs: `x86_64-linux`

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
E               subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/vh1dxirwzrmcilxrh5pg04mc9ghvw27g-git-annex-10.20260525/bin/git-annex&#x27;, &#x27;init&#x27;)&#x27; returned non-zero exit status 1.

/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py:577: CalledProcessError
=========================== short test summary info ============================
FAILED tests/test_init_annex.py::TestInitAnnexOnEmptyDir::test_init_annex_raises - subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/vh1dxirwzrmcilxrh5pg04...
============ 1 failed, 20 passed, 1 skipped, 5 deselected in 3.53s =============</pre>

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
E               subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/vh1dxirwzrmcilxrh5pg04mc9ghvw27g-git-annex-10.20260525/bin/git-annex&#x27;, &#x27;init&#x27;)&#x27; returned non-zero exit status 1.

/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/lib/python3.14/subprocess.py:578: CalledProcessError
=========================== short test summary info ============================
FAILED tests/test_init_annex.py::TestInitAnnexOnEmptyDir::test_init_annex_raises - subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/vh1dxirwzrmcilxrh5pg04...
============ 1 failed, 20 passed, 1 skipped, 5 deselected in 3.54s =============</pre>
