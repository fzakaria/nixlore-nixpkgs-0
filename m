From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [haskell-updates] git-annex: unbreak
Date: Thu, 25 Jun 2026 08:20:40 +0000
Message-ID: <534543.c4797245108@nixpkgs.nixlore.dev>
In-Reply-To: <534543@nixpkgs.nixlore.dev>
References: <534543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534543#issuecomment-4797245108
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534543`
Commit: `5f8a3af9eb60b8984f31598c964f9de337beb630`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- git-annex-metadata-gui
- haskellPackages.SQLiteDAV
- python313Packages.git-annex-adapter
- python314Packages.git-annex-adapter

  :white_check_mark: 16 packages built:

- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- git-annex (haskellPackages.git-annex)
- haskellPackages.amqp-utils
- haskellPackages.cabal2nix-unstable
- haskellPackages.distribution-nixpkgs-unstable
- haskellPackages.hackage-db-unstable
- haskellPackages.ihaskell-magic
- haskellPackages.language-nix-unstable
- haskellPackages.magic
- python313Packages.datalad-next
- python313Packages.heudiconv
- python314Packages.datalad
- python314Packages.datalad-gooey
- python314Packages.datalad-next
- python314Packages.heudiconv

---

Error logs: `x86_64-linux`

haskellPackages.SQLiteDAV
<pre>  70) SQLAR archive, MOVE, moves a subtree
       uncaught exception: IOException of type NoSuchThing
       test/archive.sqlar: copyFile:atomicCopyFileContents:withReplacementFile:copyFileToHandle:openFileWithCloseOnExec: does not exist (No such file or directory)

  To rerun use: --match &quot;/SQLAR archive/MOVE/moves a subtree/&quot; --seed 2085022418

  test/Spec.hs:1291:7:
  71) SQLAR archive, MOVE, returns 204 when overwriting an existing destination
       uncaught exception: IOException of type NoSuchThing
       test/archive.sqlar: copyFile:atomicCopyFileContents:withReplacementFile:copyFileToHandle:openFileWithCloseOnExec: does not exist (No such file or directory)

  To rerun use: --match &quot;/SQLAR archive/MOVE/returns 204 when overwriting an existing destination/&quot; --seed 2085022418

Randomized with seed 2085022418

Finished in 1.1776 seconds
82 examples, 71 failures
Test suite sqlitedav-test: FAIL
Test suite logged to: dist/test/SQLiteDAV-0.2.0.0-sqlitedav-test.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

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
E               subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/746kq7yls9vk8m7db8c8wh6xlpadd81k-git-annex-10.20260601/bin/git-annex&#x27;, &#x27;init&#x27;)&#x27; returned non-zero exit status 1.

/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py:577: CalledProcessError
=========================== short test summary info ============================
FAILED tests/test_init_annex.py::TestInitAnnexOnEmptyDir::test_init_annex_raises - subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/746kq7yls9vk8m7db8c8wh...
============ 1 failed, 20 passed, 1 skipped, 5 deselected in 3.84s =============</pre>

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
E               subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/746kq7yls9vk8m7db8c8wh6xlpadd81k-git-annex-10.20260601/bin/git-annex&#x27;, &#x27;init&#x27;)&#x27; returned non-zero exit status 1.

/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/lib/python3.14/subprocess.py:578: CalledProcessError
=========================== short test summary info ============================
FAILED tests/test_init_annex.py::TestInitAnnexOnEmptyDir::test_init_annex_raises - subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/746kq7yls9vk8m7db8c8wh...
============ 1 failed, 20 passed, 1 skipped, 5 deselected in 3.80s =============</pre>
