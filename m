From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos-rebuild-ng (aarch64-darwin)
Date: Fri, 10 Jul 2026 15:25:19 +0000
Message-ID: <539644.c4936855155@nixpkgs.nixlore.dev>
In-Reply-To: <539644@nixpkgs.nixlore.dev>
References: <539644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539644#issuecomment-4936855155
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a different failure:
```console
$ nix --version
nix (Nix) 2.34.7
$ nix build github:thiagokokada/nixpkgs/9ac7897995996815f9a2834ac9f21601c53fef6c#nixos-rebuild-ng
error: Cannot build '/nix/store/msrvj3vsqxjws9bfv1kx0skgbna1jfp5-nixos-rebuild-ng-26.11.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/06gbwgi0mn4p57yd3nwqwi68achmrff4-nixos-rebuild-ng-26.11
         /nix/store/2yz0dc1q7vqbqmp4rlrp4wwab6f1pbjz-nixos-rebuild-ng-26.11-dist
       Last 25 log lines:
       >         creating user.
       >
       >         Caller is responsible for deleting the directory when done with it.
       >         """
       >
       >         prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
       >
       >         names = _get_candidate_names()
       >         if output_type is bytes:
       >             names = map(_os.fsencode, names)
       >
       >         for seq in range(TMP_MAX):
       >             name = next(names)
       >             file = _os.path.join(dir, prefix + name + suffix)
       >             _sys.audit("tempfile.mkdtemp", file)
       >             try:
       > >               _os.mkdir(file, 0o700)
       > E               PermissionError: [Errno 13] Permission denied: '/tmp/not-too-long/nixos-rebuild.vsvnwpay'
       >
       > /nix/store/llk2h8rxqzv7zh53bi413ffibjrxskxw-python3-3.14.6/lib/python3.14/tempfile.py:381: PermissionError
       > ------------------------------ Captured log call -------------------------------
       > DEBUG    nixos_rebuild.tmpdir:tmpdir.py:69 tempdir '<TemporaryDirectory '/nix/var/nix/builds/nix-73651-2783296288/nixos-rebuild.lirzd457'>' exceeds 45 bytes limit, defaulting to '<TemporaryDirectory '/tmp/nixos-rebuild.gggvnn6h'>' instead
       > =========================== short test summary info ============================
       > FAILED tests/test_tmpdir.py::test_make_tmpdir - PermissionError: [Errno 13] Permission denied: '/tmp/not-too-long/nixos-rebuild.vsvnwpay'
       > ========================= 1 failed, 73 passed in 0.22s =========================
       For full logs, run:
         nix log /nix/store/msrvj3vsqxjws9bfv1kx0skgbna1jfp5-nixos-rebuild-ng-26.11.drv
```
