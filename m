From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Datalad next unbreak
Date: Tue, 24 Nov 2026 16:38:04 +0000
Message-ID: <592601.c7137971011@nixpkgs.nixlore.dev>
In-Reply-To: <592601@nixpkgs.nixlore.dev>
References: <592601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592601#issuecomment-7137971011
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592601`
Commit: `772e0b3a6a3885cb2caea28226bfb5a2b81ebd57`

---
### `x86_64-linux`

  ✅ 9 packages built:

- datalad-gooey
- python313Packages.datalad-core
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python313Packages.datasalad
- python314Packages.datalad-core
- python314Packages.datalad-gooey
- python314Packages.datalad-next
- python314Packages.datasalad

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- python313Packages.git-annex-adapter
- python314Packages.git-annex-adapter

  ✅ 15 packages built:

- datalad
- datalad-gooey
- git-annex (haskellPackages.git-annex)
- python313Packages.datalad
- python313Packages.datalad-core
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python313Packages.datasalad
- python313Packages.heudiconv
- python314Packages.datalad
- python314Packages.datalad-core
- python314Packages.datalad-gooey
- python314Packages.datalad-next
- python314Packages.datasalad
- python314Packages.heudiconv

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
E               subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/xhx9fa3a1qmhf5pq4nlqlv460vnkd0hi-git-annex-10.20260901/bin/git-annex&#x27;, &#x27;init&#x27;)&#x27; returned non-zero exit status 1.

/nix/store/x99c954xqhv71l56f8rj3ygqwsxnsyl0-python3-3.13.18/lib/python3.13/subprocess.py:578: CalledProcessError
=========================== short test summary info ============================
FAILED tests/test_init_annex.py::TestInitAnnexOnEmptyDir::test_init_annex_raises - subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/xhx9fa3a1qmhf5pq4nlqlv...
============ 1 failed, 20 passed, 1 skipped, 5 deselected in 17.65s ============</pre>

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
E               subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/xhx9fa3a1qmhf5pq4nlqlv460vnkd0hi-git-annex-10.20260901/bin/git-annex&#x27;, &#x27;init&#x27;)&#x27; returned non-zero exit status 1.

/nix/store/8300vahrrhky5gal8kxgxgaqjc1rwwpv-python3-3.14.10/lib/python3.14/subprocess.py:578: CalledProcessError
=========================== short test summary info ============================
FAILED tests/test_init_annex.py::TestInitAnnexOnEmptyDir::test_init_annex_raises - subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/xhx9fa3a1qmhf5pq4nlqlv...
============ 1 failed, 20 passed, 1 skipped, 5 deselected in 17.56s ============</pre>
