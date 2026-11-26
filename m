From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole: 0.24.0 -> 0.25.0
Date: Thu, 26 Nov 2026 17:01:19 +0000
Message-ID: <593586.c7198389020@nixpkgs.nixlore.dev>
In-Reply-To: <593586@nixpkgs.nixlore.dev>
References: <593586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593586#issuecomment-7198389020
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593586 --additional-package nixosTests.magic-wormhole-mailbox-server`
Commit: `d3131f4742a98f49b297c1493d3a0787c6964b9d`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- git-annex-metadata-gui
- python314Packages.git-annex-adapter
- python313Packages.git-annex-adapter

  ✅ 1 test built:

- nixosTests.magic-wormhole-mailbox-server

  ✅ 10 packages built:

- magic-wormhole
- gnome-keysign
- datalad
- git-annex (haskellPackages.git-annex)
- python313Packages.magic-wormhole
- python314Packages.magic-wormhole
- python314Packages.datalad
- python313Packages.datalad
- python314Packages.heudiconv
- python313Packages.heudiconv

---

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
E               subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/cnjn3j4ky482jija94n4x8dpz9fy3lig-git-annex-10.20260901/bin/git-annex&#x27;, &#x27;init&#x27;)&#x27; returned non-zero exit status 1.

/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/subprocess.py:578: CalledProcessError
=========================== short test summary info ============================
FAILED tests/test_init_annex.py::TestInitAnnexOnEmptyDir::test_init_annex_raises - subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/cnjn3j4ky482jija94n4x8...
============ 1 failed, 20 passed, 1 skipped, 5 deselected in 7.42s =============</pre>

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
E               subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/cnjn3j4ky482jija94n4x8dpz9fy3lig-git-annex-10.20260901/bin/git-annex&#x27;, &#x27;init&#x27;)&#x27; returned non-zero exit status 1.

/nix/store/mfgf8il6inzz4fk90aq1zjha52mn0mjl-python3-3.13.18/lib/python3.13/subprocess.py:578: CalledProcessError
=========================== short test summary info ============================
FAILED tests/test_init_annex.py::TestInitAnnexOnEmptyDir::test_init_annex_raises - subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/cnjn3j4ky482jija94n4x8...
============ 1 failed, 20 passed, 1 skipped, 5 deselected in 7.41s =============</pre>
