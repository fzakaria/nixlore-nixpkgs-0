From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: Do not remove bundled-python.
Date: Mon, 08 Sep 2025 07:40:12 +0000
Message-ID: <431428.c3265003410@nixpkgs.nixlore.dev>
In-Reply-To: <431428@nixpkgs.nixlore.dev>
References: <431428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431428#issuecomment-3265003410
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue we ran into is with google_crc32c being absent for performing checksum operation on downloads.

`google-crc32c` is already packaged in nixpkgs ([source](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/google-crc32c/default.nix)), so you should be able to add it straight into `google-cloud-sdk`'s `pythonEnv`.

Also, `platform/bundledpythonunix` makes up roughly half the package and merely re-delivers the Python interpreter and libraries that are already in nixpkgs, I see no need to keep the redundant copy.

```bash
~/tmp/google-cloud-sdk
› du -sh .
686M    .

~/tmp/google-cloud-sdk
› du -sh platform/bundledpythonunix
303M    platform/bundledpythonunix

~/tmp/google-cloud-sdk
› ll platform/bundledpythonunix/lib/python3.12/site-packages/
.rwxr-xr-x 1.1M ryan  1 1月   1980  _cffi_backend.cpython-312-x86_64-linux-gnu.so
drwxr-xr-x    - ryan  8 9月  15:44  _distutils_hack
drwxr-xr-x    - ryan  8 9月  15:44  cffi
drwxr-xr-x    - ryan  8 9月  15:44  cffi-1.16.0.dist-info
drwxr-xr-x    - ryan  8 9月  15:44  cffi.libs
drwxr-xr-x    - ryan  8 9月  15:44  crcmod
drwxr-xr-x    - ryan  8 9月  15:44  crcmod-1.7.dist-info
drwxr-xr-x    - ryan  8 9月  15:44  cryptography
drwxr-xr-x    - ryan  8 9月  15:44  cryptography-43.0.1.dist-info
.rw-r--r--  151 ryan  1 1月   1980  distutils-precedence.pth
drwxr-xr-x    - ryan  8 9月  15:44  google_crc32c
drwxr-xr-x    - ryan  8 9月  15:44  google_crc32c-1.7.1.dist-info
drwxr-xr-x    - ryan  8 9月  15:44  google_crc32c.libs
drwxr-xr-x    - ryan  8 9月  15:44  grpc
drwxr-xr-x    - ryan  8 9月  15:44  grpcio-1.71.0.dist-info
drwxr-xr-x    - ryan  8 9月  15:44  OpenSSL
drwxr-xr-x    - ryan  8 9月  15:44  pip
drwxr-xr-x    - ryan  8 9月  15:44  pip-24.3.1.dist-info
drwxr-xr-x    - ryan  8 9月  15:44  pkg_resources
drwxr-xr-x    - ryan  8 9月  15:44  pycparser
drwxr-xr-x    - ryan  8 9月  15:44  pycparser-2.22.dist-info
drwxr-xr-x    - ryan  8 9月  15:44  pyOpenSSL-24.2.1.dist-info
.rw-r--r--  119 ryan  1 1月   1980  README.txt
drwxr-xr-x    - ryan  8 9月  15:44  setuptools
drwxr-xr-x    - ryan  8 9月  15:44  setuptools-79.0.1.dist-info
drwxr-xr-x    - ryan  8 9月  15:44  wheel
drwxr-xr-x    - ryan  8 9月  15:44  wheel-0.45.1.dist-info
```
