From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Sat, 15 Nov 2025 17:19:51 +0000
Message-ID: <461884.c3536692645@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3536692645
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails already in `python3.withPackages`:
```sh
[nix-shell:~/nixpkgs]$ cat experiment-x86.nix
with import ./. { };

let
  env = python3.withPackages (ps: [ ps.requests ]);
in
# Create a derivation that runs a Python one-liner during build.
runCommand "py-import-x86" { buildInputs = [ env ]; } ''
  set -e
  echo "Interpreter: ${env}/bin/python3"
  echo "Trying import..."
  if ! ${env}/bin/python3 - <<'EOF' > result.json 2>&1
import json, sys
import requests
json.dump({
  "sys_executable": sys.executable,
  "sys_path": sys.path,
  "requests_file": requests.__file__,
}, sys.stdout)
EOF
  then
    echo "FAILED: import requests" >&2
    cat result.json >&2 || true
    exit 1
  fi
  cat result.json
  cp result.json "$out"
''
[nix-shell:~/nixpkgs]$ nix-build experiment-x86.nix
this derivation will be built:
  /nix/store/7hfp8bwzqj8v4p2qkmbfrddyibb2m706-py-import-x86.drv
building '/nix/store/7hfp8bwzqj8v4p2qkmbfrddyibb2m706-py-import-x86.drv'...
Interpreter: /nix/store/2idddl847vbppmjazpwgm6xvx5v121k9-python3-3.13.9-env/bin/python3
Trying import...
{"sys_executable": "/nix/store/2idddl847vbppmjazpwgm6xvx5v121k9-python3-3.13.9-env/bin/python3", "sys_path": ["", "/nix/store/2idddl847vbppmjazpwgm6xvx5v121k9-python3-3.13.9-env/lib/python313.zip", "/nix/store/2idddl847vbppmjazpwgm6xvx5v121k9-python3-3.13.9-env/lib/python3.13", "/nix/store/2idddl847vbppmjazpwgm6xvx5v121k9-python3-3.13.9-env/lib/python3.13/lib-dynload", "/nix/store/2idddl847vbppmjazpwgm6xvx5v121k9-python3-3.13.9-env/lib/python3.13/site-packages"], "requests_file": "/nix/store/2idddl847vbppmjazpwgm6xvx5v121k9-python3-3.13.9-env/lib/python3.13/site-packages/requests/__init__.py"}
/nix/store/cxbjh3c21bqr387jb22dccg5x0rkfl7y-py-import-x86
[nix-shell:~/nixpkgs]$ nix-build experiment-x86.nix --eval-system x86_64-linux
this derivation will be built:
  /nix/store/84hfzlchylybvdfmjahmqkhlrv1p5zwr-py-import-x86.drv
building '/nix/store/84hfzlchylybvdfmjahmqkhlrv1p5zwr-py-import-x86.drv'...
Interpreter: /nix/store/lb066idmg8hjkfr3p8klz4aym4vpvsy2-python3-3.13.9-env/bin/python3
Trying import...
FAILED: import requests
Traceback (most recent call last):
  File "<stdin>", line 2, in <module>
ModuleNotFoundError: No module named 'requests'
error: Cannot build '/nix/store/84hfzlchylybvdfmjahmqkhlrv1p5zwr-py-import-x86.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/43z03jjxqh42qhkxpg190bflydjd5p4m-py-import-x86
       Last 6 log lines:
       > Interpreter: /nix/store/lb066idmg8hjkfr3p8klz4aym4vpvsy2-python3-3.13.9-env/bin/python3
       > Trying import...
       > FAILED: import requests
       > Traceback (most recent call last):
       >   File "<stdin>", line 2, in <module>
       > ModuleNotFoundError: No module named 'requests'
       For full logs, run:
         nix log /nix/store/84hfzlchylybvdfmjahmqkhlrv1p5zwr-py-import-x86.drv
[nix-shell:~/nixpkgs]$ ll /nix/store/lb066idmg8hjkfr3p8klz4aym4vpvsy2-python3-3.13.9-env/lib/python3.13/site-packages/ | grep requests
lrwxrwxrwx 4 root root 108 Jan  1  1970 requests -> /nix/store/yg71z65c1vi2wj463gapkwd1ckgxh7h3-python3.13-requests-2.32.5/lib/python3.13/site-packages/requests
lrwxrwxrwx 4 root root 125 Jan  1  1970 requests-2.32.5.dist-info -> /nix/store/yg71z65c1vi2wj463gapkwd1ckgxh7h3-python3.13-requests-2.32.5/lib/python3.13/site-packages/requests-2.32.5.dist-info
```
