From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Wed, 24 Dec 2025 20:24:33 +0000
Message-ID: <473846.c3690461267@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3690461267
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473846`
Commit: [`11270c9764e0d1ec96e7b848d8dd2cdaa8e9b7e7`](https://github.com/NixOS/nixpkgs/commit/11270c9764e0d1ec96e7b848d8dd2cdaa8e9b7e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/11270c9764e0d1ec96e7b848d8dd2cdaa8e9b7e7..pull/473846/head))
Merge: [`a462b959438a11b54310aaa1dcc19402e4d8ecb8`](https://github.com/NixOS/nixpkgs/commit/a462b959438a11b54310aaa1dcc19402e4d8ecb8)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/20493226112

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- openllm
- openllm.dist

  :white_check_mark: 4 packages built:

- tests.fetchgit.prefetch-git-no-add-path
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- openllm
- openllm.dist

  :white_check_mark: 4 packages built:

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

  :white_check_mark: 3 packages built:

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
E               subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;bork&#x27;, &#x27;download&#x27;, &#x27;gh:duckinator/emanate&#x27;, &#x27;v7.0.0&#x27;]&#x27; returned non-zero exit status 1.

/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/subprocess.py:577: CalledProcessError
=========================== short test summary info ============================
FAILED bork/tests/test_cmd_download.py::test_download - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/84s01mzl74vh69aphpl3rf...
============= 1 failed, 3 passed, 5 deselected in 79.42s (0:01:19) =============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- openllm
- openllm.dist

  :white_check_mark: 4 packages built:

- tests.fetchgit.prefetch-git-no-add-path
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork
