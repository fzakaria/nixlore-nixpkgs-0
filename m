From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.pytest: don't wrap binaries"
Date: Tue, 14 Oct 2025 19:32:37 +0000
Message-ID: <451506.c3403312044@nixpkgs.nixlore.dev>
In-Reply-To: <451506@nixpkgs.nixlore.dev>
References: <451506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451506#issuecomment-3403312044
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
let
  pkgs = import <nixpkgs> { };
  env = pkgs.python3.withPackages (ps: with ps; [
    pytest
    requests
  ]);
in
  pkgs.runCommand "test-pytest" {
    nativeBuildInputs = [ env ];
  } ''
    cat > test_foo.py <<EOF
    import pytest
    import subprocess
    def test_meow():
        import requests
        subprocess.check_call(['pytest', '-k', 'awoo'])
    EOF
    cat > test_bar.py <<EOF
    def test_awoo():
        import requests
        ...
    EOF

    pytest -k meow
  ''
```
I think this shows the problem.

It passes test_meow far enough to import requests and then fail test_awoo.
