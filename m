From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Wed, 14 Jan 2026 13:23:18 +0000
Message-ID: <473846.c3749550492@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3749550492
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473846`
Commit: [`1c01092d640581bf8afc9bf9583137e210a616ca`](https://github.com/NixOS/nixpkgs/commit/1c01092d640581bf8afc9bf9583137e210a616ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c01092d640581bf8afc9bf9583137e210a616ca..pull/473846/head))
Merge: [`1ee596370a038ac20c769e35bca958b090b92285`](https://github.com/NixOS/nixpkgs/commit/1ee596370a038ac20c769e35bca958b090b92285)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/20994299206

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- openllm
- openllm.dist

  :white_check_mark: 5 packages built:

- fnlfmt
- tests.fetchgit.prefetch-git-no-add-path
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- openllm
- openllm.dist

  :white_check_mark: 5 packages built:

- fnlfmt
- tests.fetchgit.prefetch-git-no-add-path
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- openllm
- openllm.dist
- tests.testers.runCommand.bork

  :white_check_mark: 4 packages built:

- fnlfmt
- tests.fetchgit.prefetch-git-no-add-path
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference

---

Error logs: `x86_64-darwin`

tests.testers.runCommand.bork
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
E               subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/s0z3ix6qf9gz6b8wz909lwnlnykr1nlj-python3-3.13.11/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;bork&#x27;, &#x27;download&#x27;, &#x27;gh:duckinator/emanate&#x27;, &#x27;v7.0.0&#x27;]&#x27; returned non-zero exit status 1.

/nix/store/s0z3ix6qf9gz6b8wz909lwnlnykr1nlj-python3-3.13.11/lib/python3.13/subprocess.py:577: CalledProcessError
=========================== short test summary info ============================
FAILED bork/tests/test_cmd_download.py::test_download - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/s0z3ix6qf9gz6b8wz909lw...
============= 1 failed, 3 passed, 5 deselected in 99.19s (0:01:39) =============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- openllm
- openllm.dist
- tests.testers.runCommand.bork

  :white_check_mark: 4 packages built:

- fnlfmt
- tests.fetchgit.prefetch-git-no-add-path
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference

---

Error logs: `aarch64-darwin`

tests.testers.runCommand.bork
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
E               subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;bork&#x27;, &#x27;download&#x27;, &#x27;gh:duckinator/emanate&#x27;, &#x27;v7.0.0&#x27;]&#x27; returned non-zero exit status 1.

/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/subprocess.py:577: CalledProcessError
=========================== short test summary info ============================
FAILED bork/tests/test_cmd_download.py::test_download - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/48ak878425b9wyrkwd826d...
================== 1 failed, 3 passed, 5 deselected in 36.49s ==================</pre>
