From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: preserve local environment in nix.copy_closure via append_local_env
Date: Thu, 12 Mar 2026 13:59:30 +0000
Message-ID: <495617.c4046997398@nixpkgs.nixlore.dev>
In-Reply-To: <495617@nixpkgs.nixlore.dev>
References: <495617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495617#issuecomment-4046997398
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495617`
Commit: [`0f1eade11628fd2d7b3e5362c6b69f372b996c8a`](https://github.com/NixOS/nixpkgs/commit/0f1eade11628fd2d7b3e5362c6b69f372b996c8a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f1eade11628fd2d7b3e5362c6b69f372b996c8a..pull/495617/head))
Merge: [`56a17d0fc266198b08311ed512421ca4a0aee6af`](https://github.com/NixOS/nixpkgs/commit/56a17d0fc266198b08311ed512421ca4a0aee6af)

Logs: https://github.com/thiagokokada/nixpkgs-review-gha/actions/runs/23005465828

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 8 packages failed to build:

- nixos-rebuild-ng
- nixos-rebuild-ng.dist
- nixosTests.simple
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---

Error logs: `x86_64-linux`

nixos-rebuild-ng
<pre> call([&#x27;nix-store&#x27;, &#x27;--realise&#x27;, PosixPath(&#x27;/path/to/file&#x27;), &#x27;--add-root&#x27;, PosixPath(&#x27;/tmp/tmpdir/00000000000000000000000000000002&#x27;), &#x27;--realise&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;readlink&#x27;, &#x27;-f&#x27;, &#x27;/tmp/tmpdir/config&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;rm&#x27;, &#x27;-rf&#x27;, PosixPath(&#x27;/tmp/tmpdir&#x27;)], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), check=False)]
  Actual: [call([&#x27;nix-instantiate&#x27;, &#x27;&lt;nixpkgs/nixos&gt;&#x27;, &#x27;--attr&#x27;, &#x27;preAttr.config.system.build.toplevel&#x27;, &#x27;--add-root&#x27;, PosixPath(&#x27;/build/nixos-rebuild.30h68c0i/00000000000000000000000000000001&#x27;), &#x27;--inst&#x27;], stdout=-1),
 call([&#x27;nix-copy-closure&#x27;, &#x27;--copy&#x27;, &#x27;--to&#x27;, &#x27;user@host&#x27;, PosixPath(&#x27;/path/to/file&#x27;)], append_local_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;--ssh opts -o ControlMaster=auto -o ControlPath=/build/nixos-rebuild.30h68c0i/ssh-%n -o ControlPersist=60&#x27;}),
 call([&#x27;mktemp&#x27;, &#x27;-d&#x27;, &#x27;-t&#x27;, &#x27;nixos-rebuild.XXXXX&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;nix-store&#x27;, &#x27;--realise&#x27;, PosixPath(&#x27;/path/to/file&#x27;), &#x27;--add-root&#x27;, PosixPath(&#x27;/tmp/tmpdir/00000000000000000000000000000002&#x27;), &#x27;--realise&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;readlink&#x27;, &#x27;-f&#x27;, &#x27;/tmp/tmpdir/config&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;rm&#x27;, &#x27;-rf&#x27;, PosixPath(&#x27;/tmp/tmpdir&#x27;)], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), check=False)]
FAILED tests/test_nix.py::test_build_remote_flake - AssertionError: Calls not found.
Expected: [call([&#x27;nix&#x27;, &#x27;--extra-experimental-features&#x27;, &#x27;nix-command flakes&#x27;, &#x27;eval&#x27;, &#x27;--raw&#x27;, &#x27;/flake.nix#nixosConfigurations.&quot;hostname&quot;.config.system.build.toplevel.drvPath&#x27;, &#x27;--flake&#x27;], stdout=-1),
 call([&#x27;nix-copy-closure&#x27;, &#x27;--copy&#x27;, &#x27;--to&#x27;, &#x27;user@host&#x27;, PosixPath(&#x27;/path/to/file&#x27;)], append_popen_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;--ssh opts -o ControlMaster=auto -o ControlPath=/build/nixos-rebuild.30h68c0i/ssh-%n -o ControlPersist=60&#x27;}),
 call([&#x27;nix&#x27;, &#x27;--extra-experimental-features&#x27;, &#x27;nix-command flakes&#x27;, &#x27;build&#x27;, &#x27;/path/to/file^*&#x27;, &#x27;--print-out-paths&#x27;, &#x27;--build&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1)]
  Actual: [call([&#x27;nix&#x27;, &#x27;--extra-experimental-features&#x27;, &#x27;nix-command flakes&#x27;, &#x27;eval&#x27;, &#x27;--raw&#x27;, &#x27;/flake.nix#nixosConfigurations.&quot;hostname&quot;.config.system.build.toplevel.drvPath&#x27;, &#x27;--flake&#x27;], stdout=-1),
 call([&#x27;nix-copy-closure&#x27;, &#x27;--copy&#x27;, &#x27;--to&#x27;, &#x27;user@host&#x27;, PosixPath(&#x27;/path/to/file&#x27;)], append_local_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;--ssh opts -o ControlMaster=auto -o ControlPath=/build/nixos-rebuild.30h68c0i/ssh-%n -o ControlPersist=60&#x27;}),
 call([&#x27;nix&#x27;, &#x27;--extra-experimental-features&#x27;, &#x27;nix-command flakes&#x27;, &#x27;build&#x27;, &#x27;/path/to/file^*&#x27;, &#x27;--print-out-paths&#x27;, &#x27;--build&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1)]
FAILED tests/test_nix.py::test_copy_closure - AssertionError: expected call not found.
Expected: run_wrapper([&#x27;nix-copy-closure&#x27;, &#x27;--to&#x27;, &#x27;user@target.host&#x27;, PosixPath(&#x27;/path/to/closure&#x27;)], append_popen_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;-o ControlMaster=auto -o ControlPath=/build/nixos-rebuild.30h68c0i/ssh-%n -o ControlPersist=60&#x27;})
  Actual: run_wrapper([&#x27;nix-copy-closure&#x27;, &#x27;--to&#x27;, &#x27;user@target.host&#x27;, PosixPath(&#x27;/path/to/closure&#x27;)], append_local_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;-o ControlMaster=auto -o ControlPath=/build/nixos-rebuild.30h68c0i/ssh-%n -o ControlPersist=60&#x27;})
========================= 3 failed, 56 passed in 0.69s =========================</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 8 packages failed to build:

- nixos-rebuild-ng
- nixos-rebuild-ng.dist
- nixosTests.simple
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---

Error logs: `aarch64-linux`

nixos-rebuild-ng
<pre> call([&#x27;nix-store&#x27;, &#x27;--realise&#x27;, PosixPath(&#x27;/path/to/file&#x27;), &#x27;--add-root&#x27;, PosixPath(&#x27;/tmp/tmpdir/00000000000000000000000000000002&#x27;), &#x27;--realise&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;readlink&#x27;, &#x27;-f&#x27;, &#x27;/tmp/tmpdir/config&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;rm&#x27;, &#x27;-rf&#x27;, PosixPath(&#x27;/tmp/tmpdir&#x27;)], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), check=False)]
  Actual: [call([&#x27;nix-instantiate&#x27;, &#x27;&lt;nixpkgs/nixos&gt;&#x27;, &#x27;--attr&#x27;, &#x27;preAttr.config.system.build.toplevel&#x27;, &#x27;--add-root&#x27;, PosixPath(&#x27;/build/nixos-rebuild.pvpru5gy/00000000000000000000000000000001&#x27;), &#x27;--inst&#x27;], stdout=-1),
 call([&#x27;nix-copy-closure&#x27;, &#x27;--copy&#x27;, &#x27;--to&#x27;, &#x27;user@host&#x27;, PosixPath(&#x27;/path/to/file&#x27;)], append_local_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;--ssh opts -o ControlMaster=auto -o ControlPath=/build/nixos-rebuild.pvpru5gy/ssh-%n -o ControlPersist=60&#x27;}),
 call([&#x27;mktemp&#x27;, &#x27;-d&#x27;, &#x27;-t&#x27;, &#x27;nixos-rebuild.XXXXX&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;nix-store&#x27;, &#x27;--realise&#x27;, PosixPath(&#x27;/path/to/file&#x27;), &#x27;--add-root&#x27;, PosixPath(&#x27;/tmp/tmpdir/00000000000000000000000000000002&#x27;), &#x27;--realise&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;readlink&#x27;, &#x27;-f&#x27;, &#x27;/tmp/tmpdir/config&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;rm&#x27;, &#x27;-rf&#x27;, PosixPath(&#x27;/tmp/tmpdir&#x27;)], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), check=False)]
FAILED tests/test_nix.py::test_build_remote_flake - AssertionError: Calls not found.
Expected: [call([&#x27;nix&#x27;, &#x27;--extra-experimental-features&#x27;, &#x27;nix-command flakes&#x27;, &#x27;eval&#x27;, &#x27;--raw&#x27;, &#x27;/flake.nix#nixosConfigurations.&quot;hostname&quot;.config.system.build.toplevel.drvPath&#x27;, &#x27;--flake&#x27;], stdout=-1),
 call([&#x27;nix-copy-closure&#x27;, &#x27;--copy&#x27;, &#x27;--to&#x27;, &#x27;user@host&#x27;, PosixPath(&#x27;/path/to/file&#x27;)], append_popen_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;--ssh opts -o ControlMaster=auto -o ControlPath=/build/nixos-rebuild.pvpru5gy/ssh-%n -o ControlPersist=60&#x27;}),
 call([&#x27;nix&#x27;, &#x27;--extra-experimental-features&#x27;, &#x27;nix-command flakes&#x27;, &#x27;build&#x27;, &#x27;/path/to/file^*&#x27;, &#x27;--print-out-paths&#x27;, &#x27;--build&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1)]
  Actual: [call([&#x27;nix&#x27;, &#x27;--extra-experimental-features&#x27;, &#x27;nix-command flakes&#x27;, &#x27;eval&#x27;, &#x27;--raw&#x27;, &#x27;/flake.nix#nixosConfigurations.&quot;hostname&quot;.config.system.build.toplevel.drvPath&#x27;, &#x27;--flake&#x27;], stdout=-1),
 call([&#x27;nix-copy-closure&#x27;, &#x27;--copy&#x27;, &#x27;--to&#x27;, &#x27;user@host&#x27;, PosixPath(&#x27;/path/to/file&#x27;)], append_local_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;--ssh opts -o ControlMaster=auto -o ControlPath=/build/nixos-rebuild.pvpru5gy/ssh-%n -o ControlPersist=60&#x27;}),
 call([&#x27;nix&#x27;, &#x27;--extra-experimental-features&#x27;, &#x27;nix-command flakes&#x27;, &#x27;build&#x27;, &#x27;/path/to/file^*&#x27;, &#x27;--print-out-paths&#x27;, &#x27;--build&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1)]
FAILED tests/test_nix.py::test_copy_closure - AssertionError: expected call not found.
Expected: run_wrapper([&#x27;nix-copy-closure&#x27;, &#x27;--to&#x27;, &#x27;user@target.host&#x27;, PosixPath(&#x27;/path/to/closure&#x27;)], append_popen_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;-o ControlMaster=auto -o ControlPath=/build/nixos-rebuild.pvpru5gy/ssh-%n -o ControlPersist=60&#x27;})
  Actual: run_wrapper([&#x27;nix-copy-closure&#x27;, &#x27;--to&#x27;, &#x27;user@target.host&#x27;, PosixPath(&#x27;/path/to/closure&#x27;)], append_local_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;-o ControlMaster=auto -o ControlPath=/build/nixos-rebuild.pvpru5gy/ssh-%n -o ControlPersist=60&#x27;})
========================= 3 failed, 56 passed in 0.53s =========================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- nixos-rebuild-ng
- nixos-rebuild-ng.dist

---

Error logs: `x86_64-darwin`

nixos-rebuild-ng
<pre> call([&#x27;nix-store&#x27;, &#x27;--realise&#x27;, PosixPath(&#x27;/path/to/file&#x27;), &#x27;--add-root&#x27;, PosixPath(&#x27;/tmp/tmpdir/00000000000000000000000000000002&#x27;), &#x27;--realise&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;readlink&#x27;, &#x27;-f&#x27;, &#x27;/tmp/tmpdir/config&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;rm&#x27;, &#x27;-rf&#x27;, PosixPath(&#x27;/tmp/tmpdir&#x27;)], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), check=False)]
  Actual: [call([&#x27;nix-instantiate&#x27;, &#x27;&lt;nixpkgs/nixos&gt;&#x27;, &#x27;--attr&#x27;, &#x27;preAttr.config.system.build.toplevel&#x27;, &#x27;--add-root&#x27;, PosixPath(&#x27;/nix/build/nix-14227-3268967022/nixos-rebuild.zanwg7cd/00000000000000000000000000000001&#x27;), &#x27;--inst&#x27;], stdout=-1),
 call([&#x27;nix-copy-closure&#x27;, &#x27;--copy&#x27;, &#x27;--to&#x27;, &#x27;user@host&#x27;, PosixPath(&#x27;/path/to/file&#x27;)], append_local_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;--ssh opts -o ControlMaster=auto -o ControlPath=/nix/build/nix-14227-3268967022/nixos-rebuild.zanwg7cd/ssh-%n -o ControlPersist=60&#x27;}),
 call([&#x27;mktemp&#x27;, &#x27;-d&#x27;, &#x27;-t&#x27;, &#x27;nixos-rebuild.XXXXX&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;nix-store&#x27;, &#x27;--realise&#x27;, PosixPath(&#x27;/path/to/file&#x27;), &#x27;--add-root&#x27;, PosixPath(&#x27;/tmp/tmpdir/00000000000000000000000000000002&#x27;), &#x27;--realise&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;readlink&#x27;, &#x27;-f&#x27;, &#x27;/tmp/tmpdir/config&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;rm&#x27;, &#x27;-rf&#x27;, PosixPath(&#x27;/tmp/tmpdir&#x27;)], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), check=False)]
FAILED tests/test_nix.py::test_build_remote_flake - AssertionError: Calls not found.
Expected: [call([&#x27;nix&#x27;, &#x27;--extra-experimental-features&#x27;, &#x27;nix-command flakes&#x27;, &#x27;eval&#x27;, &#x27;--raw&#x27;, &#x27;/flake.nix#nixosConfigurations.&quot;hostname&quot;.config.system.build.toplevel.drvPath&#x27;, &#x27;--flake&#x27;], stdout=-1),
 call([&#x27;nix-copy-closure&#x27;, &#x27;--copy&#x27;, &#x27;--to&#x27;, &#x27;user@host&#x27;, PosixPath(&#x27;/path/to/file&#x27;)], append_popen_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;--ssh opts -o ControlMaster=auto -o ControlPath=/nix/build/nix-14227-3268967022/nixos-rebuild.zanwg7cd/ssh-%n -o ControlPersist=60&#x27;}),
 call([&#x27;nix&#x27;, &#x27;--extra-experimental-features&#x27;, &#x27;nix-command flakes&#x27;, &#x27;build&#x27;, &#x27;/path/to/file^*&#x27;, &#x27;--print-out-paths&#x27;, &#x27;--build&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1)]
  Actual: [call([&#x27;nix&#x27;, &#x27;--extra-experimental-features&#x27;, &#x27;nix-command flakes&#x27;, &#x27;eval&#x27;, &#x27;--raw&#x27;, &#x27;/flake.nix#nixosConfigurations.&quot;hostname&quot;.config.system.build.toplevel.drvPath&#x27;, &#x27;--flake&#x27;], stdout=-1),
 call([&#x27;nix-copy-closure&#x27;, &#x27;--copy&#x27;, &#x27;--to&#x27;, &#x27;user@host&#x27;, PosixPath(&#x27;/path/to/file&#x27;)], append_local_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;--ssh opts -o ControlMaster=auto -o ControlPath=/nix/build/nix-14227-3268967022/nixos-rebuild.zanwg7cd/ssh-%n -o ControlPersist=60&#x27;}),
 call([&#x27;nix&#x27;, &#x27;--extra-experimental-features&#x27;, &#x27;nix-command flakes&#x27;, &#x27;build&#x27;, &#x27;/path/to/file^*&#x27;, &#x27;--print-out-paths&#x27;, &#x27;--build&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1)]
FAILED tests/test_nix.py::test_copy_closure - AssertionError: expected call not found.
Expected: run_wrapper([&#x27;nix-copy-closure&#x27;, &#x27;--to&#x27;, &#x27;user@target.host&#x27;, PosixPath(&#x27;/path/to/closure&#x27;)], append_popen_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;-o ControlMaster=auto -o ControlPath=/nix/build/nix-14227-3268967022/nixos-rebuild.zanwg7cd/ssh-%n -o ControlPersist=60&#x27;})
  Actual: run_wrapper([&#x27;nix-copy-closure&#x27;, &#x27;--to&#x27;, &#x27;user@target.host&#x27;, PosixPath(&#x27;/path/to/closure&#x27;)], append_local_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;-o ControlMaster=auto -o ControlPath=/nix/build/nix-14227-3268967022/nixos-rebuild.zanwg7cd/ssh-%n -o ControlPersist=60&#x27;})
========================= 3 failed, 56 passed in 1.39s =========================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- nixos-rebuild-ng
- nixos-rebuild-ng.dist

---

Error logs: `aarch64-darwin`

nixos-rebuild-ng
<pre> call([&#x27;nix-store&#x27;, &#x27;--realise&#x27;, PosixPath(&#x27;/path/to/file&#x27;), &#x27;--add-root&#x27;, PosixPath(&#x27;/tmp/tmpdir/00000000000000000000000000000002&#x27;), &#x27;--realise&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;readlink&#x27;, &#x27;-f&#x27;, &#x27;/tmp/tmpdir/config&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;rm&#x27;, &#x27;-rf&#x27;, PosixPath(&#x27;/tmp/tmpdir&#x27;)], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), check=False)]
  Actual: [call([&#x27;nix-instantiate&#x27;, &#x27;&lt;nixpkgs/nixos&gt;&#x27;, &#x27;--attr&#x27;, &#x27;preAttr.config.system.build.toplevel&#x27;, &#x27;--add-root&#x27;, PosixPath(&#x27;/nix/build/nix-27685-633132701/nixos-rebuild.tp00b8sx/00000000000000000000000000000001&#x27;), &#x27;--inst&#x27;], stdout=-1),
 call([&#x27;nix-copy-closure&#x27;, &#x27;--copy&#x27;, &#x27;--to&#x27;, &#x27;user@host&#x27;, PosixPath(&#x27;/path/to/file&#x27;)], append_local_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;--ssh opts -o ControlMaster=auto -o ControlPath=/nix/build/nix-27685-633132701/nixos-rebuild.tp00b8sx/ssh-%n -o ControlPersist=60&#x27;}),
 call([&#x27;mktemp&#x27;, &#x27;-d&#x27;, &#x27;-t&#x27;, &#x27;nixos-rebuild.XXXXX&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;nix-store&#x27;, &#x27;--realise&#x27;, PosixPath(&#x27;/path/to/file&#x27;), &#x27;--add-root&#x27;, PosixPath(&#x27;/tmp/tmpdir/00000000000000000000000000000002&#x27;), &#x27;--realise&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;readlink&#x27;, &#x27;-f&#x27;, &#x27;/tmp/tmpdir/config&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1),
 call([&#x27;rm&#x27;, &#x27;-rf&#x27;, PosixPath(&#x27;/tmp/tmpdir&#x27;)], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), check=False)]
FAILED tests/test_nix.py::test_build_remote_flake - AssertionError: Calls not found.
Expected: [call([&#x27;nix&#x27;, &#x27;--extra-experimental-features&#x27;, &#x27;nix-command flakes&#x27;, &#x27;eval&#x27;, &#x27;--raw&#x27;, &#x27;/flake.nix#nixosConfigurations.&quot;hostname&quot;.config.system.build.toplevel.drvPath&#x27;, &#x27;--flake&#x27;], stdout=-1),
 call([&#x27;nix-copy-closure&#x27;, &#x27;--copy&#x27;, &#x27;--to&#x27;, &#x27;user@host&#x27;, PosixPath(&#x27;/path/to/file&#x27;)], append_popen_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;--ssh opts -o ControlMaster=auto -o ControlPath=/nix/build/nix-27685-633132701/nixos-rebuild.tp00b8sx/ssh-%n -o ControlPersist=60&#x27;}),
 call([&#x27;nix&#x27;, &#x27;--extra-experimental-features&#x27;, &#x27;nix-command flakes&#x27;, &#x27;build&#x27;, &#x27;/path/to/file^*&#x27;, &#x27;--print-out-paths&#x27;, &#x27;--build&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1)]
  Actual: [call([&#x27;nix&#x27;, &#x27;--extra-experimental-features&#x27;, &#x27;nix-command flakes&#x27;, &#x27;eval&#x27;, &#x27;--raw&#x27;, &#x27;/flake.nix#nixosConfigurations.&quot;hostname&quot;.config.system.build.toplevel.drvPath&#x27;, &#x27;--flake&#x27;], stdout=-1),
 call([&#x27;nix-copy-closure&#x27;, &#x27;--copy&#x27;, &#x27;--to&#x27;, &#x27;user@host&#x27;, PosixPath(&#x27;/path/to/file&#x27;)], append_local_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;--ssh opts -o ControlMaster=auto -o ControlPath=/nix/build/nix-27685-633132701/nixos-rebuild.tp00b8sx/ssh-%n -o ControlPersist=60&#x27;}),
 call([&#x27;nix&#x27;, &#x27;--extra-experimental-features&#x27;, &#x27;nix-command flakes&#x27;, &#x27;build&#x27;, &#x27;/path/to/file^*&#x27;, &#x27;--print-out-paths&#x27;, &#x27;--build&#x27;], remote=Remote(host=&#x27;user@host&#x27;, opts=[], sudo_password=None), stdout=-1)]
FAILED tests/test_nix.py::test_copy_closure - AssertionError: expected call not found.
Expected: run_wrapper([&#x27;nix-copy-closure&#x27;, &#x27;--to&#x27;, &#x27;user@target.host&#x27;, PosixPath(&#x27;/path/to/closure&#x27;)], append_popen_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;-o ControlMaster=auto -o ControlPath=/nix/build/nix-27685-633132701/nixos-rebuild.tp00b8sx/ssh-%n -o ControlPersist=60&#x27;})
  Actual: run_wrapper([&#x27;nix-copy-closure&#x27;, &#x27;--to&#x27;, &#x27;user@target.host&#x27;, PosixPath(&#x27;/path/to/closure&#x27;)], append_local_env={&#x27;NIX_SSHOPTS&#x27;: &#x27;-o ControlMaster=auto -o ControlPath=/nix/build/nix-27685-633132701/nixos-rebuild.tp00b8sx/ssh-%n -o ControlPersist=60&#x27;})
========================= 3 failed, 56 passed in 0.59s =========================</pre>
