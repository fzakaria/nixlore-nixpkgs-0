From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: refactor tempdir context manager in test_tmpdir.py
Date: Fri, 10 Jul 2026 15:27:45 +0000
Message-ID: <540017.c4936875425@nixpkgs.nixlore.dev>
In-Reply-To: <540017@nixpkgs.nixlore.dev>
References: <540017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540017#issuecomment-4936875425
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540017`
Commit: `aead86a3b85421e1dc5d0075a9123afc558fdf61`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- lixPackageSets.lix_2_94.nixos-rebuild-ng
- nixos-rebuild-ng

  :white_check_mark: 2 packages built:

- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.latest.nixos-rebuild-ng (lixPackageSets.lix_2_95.nixos-rebuild-ng, lixPackageSets.stable.nixos-rebuild-ng)

---

lixPackageSets.lix_2_94.nixos-rebuild-ng
<pre>        prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)

        names = _get_candidate_names()
        if output_type is bytes:
            names = map(_os.fsencode, names)

        for seq in range(TMP_MAX):
            name = next(names)
            file = _os.path.join(dir, prefix + name + suffix)
            _sys.audit(&quot;tempfile.mkdtemp&quot;, file)
            try:
&gt;               _os.mkdir(file, 0o700)
E               PermissionError: [Errno 13] Permission denied: &#x27;/tmp/not-too-long/nixos-rebuild._mduf436&#x27;

/nix/store/llk2h8rxqzv7zh53bi413ffibjrxskxw-python3-3.14.6/lib/python3.14/tempfile.py:381: PermissionError
------------------------------ Captured log call -------------------------------
DEBUG    nixos_rebuild.tmpdir:tmpdir.py:69 tempdir &#x27;&lt;TemporaryDirectory &#x27;/nix/var/nix/builds/nix-83573-2423730981/nixos-rebuild.tdw2fqoc&#x27;&gt;&#x27; exceeds 45 bytes limit, defaulting to &#x27;&lt;TemporaryDirectory &#x27;/tmp/nixos-rebuild.onl1m5po&#x27;&gt;&#x27; instead
=========================== short test summary info ============================
FAILED tests/test_tmpdir.py::test_make_tmpdir - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/not-too-long/nixos-rebuild._mduf436&#x27;
========================= 1 failed, 73 passed in 0.23s =========================</pre>

nixos-rebuild-ng
<pre>        prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)

        names = _get_candidate_names()
        if output_type is bytes:
            names = map(_os.fsencode, names)

        for seq in range(TMP_MAX):
            name = next(names)
            file = _os.path.join(dir, prefix + name + suffix)
            _sys.audit(&quot;tempfile.mkdtemp&quot;, file)
            try:
&gt;               _os.mkdir(file, 0o700)
E               PermissionError: [Errno 13] Permission denied: &#x27;/tmp/not-too-long/nixos-rebuild.trmrtzz5&#x27;

/nix/store/llk2h8rxqzv7zh53bi413ffibjrxskxw-python3-3.14.6/lib/python3.14/tempfile.py:381: PermissionError
------------------------------ Captured log call -------------------------------
DEBUG    nixos_rebuild.tmpdir:tmpdir.py:69 tempdir &#x27;&lt;TemporaryDirectory &#x27;/nix/var/nix/builds/nix-83573-2423730983/nixos-rebuild.nm5shtu2&#x27;&gt;&#x27; exceeds 45 bytes limit, defaulting to &#x27;&lt;TemporaryDirectory &#x27;/tmp/nixos-rebuild.gfrx73id&#x27;&gt;&#x27; instead
=========================== short test summary info ============================
FAILED tests/test_tmpdir.py::test_make_tmpdir - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/not-too-long/nixos-rebuild.trmrtzz5&#x27;
========================= 1 failed, 73 passed in 0.23s =========================</pre>
