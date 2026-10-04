From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mistral-vibe
Date: Sun, 04 Oct 2026 13:40:35 +0000
Message-ID: <567218.c5980603341@nixpkgs.nixlore.dev>
In-Reply-To: <567218@nixpkgs.nixlore.dev>
References: <567218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567218#issuecomment-5980603341
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the naive approach to add `bash` to the build inputs (https://wiki.nixos.org/wiki/Overlays#Adding_patches):
```nix
pkgs.unstable.mistral-vibe.overrideAttrs (previous: {
  nativeCheckInputs = (previous.nativeCheckInputs or [ ]) ++ [ pkgs.bash ];
});
```
But it does not work.  Same error.

The issue might be the `PATH`:
```
mistral-vibe> self = <Popen: returncode: 255 args: ['bash', '/build/source/scripts/install.sh']>
mistral-vibe> args = ['bash', '/build/source/scripts/install.sh'], executable = b'bash'
mistral-vibe> preexec_fn = None, close_fds = True, pass_fds = ()
mistral-vibe> cwd = PosixPath('/build/source')
mistral-vibe> env = {'HOME': '/build/pytest-of-nixbld/pytest-0/popen-gw3/test_update_succeeds_when_vibe0/home', 'PATH': '/build/pytest-of-nixbld/pytest-0/popen-gw3/test_update_succeeds_when_vibe0/fake-bin:/usr/bin:/bin', 'TERM': 'dumb', 'UV_TOOL_BIN_DIR': '/build/pytest-of-nixbld/pytest-0/popen-gw3/test_update_succeeds_when_vibe0/fake-bin'}
```
Or, because it's a Python package, it might need a different override approach, like https://wiki.nixos.org/wiki/Overlays#Python_Packages_Overlay ?
