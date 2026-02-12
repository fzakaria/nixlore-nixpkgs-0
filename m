From: "waltharius" <waltharius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buku 5.1: bukuserver fails with "No module named 'flask_admin.theme'"
Date: Thu, 12 Feb 2026 06:07:32 +0000
Message-ID: <489688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489688
X-GitHub-Login: waltharius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description
Buku 5.1's bukuserver fails to start due to missing flask-admin.theme module.

## Steps to reproduce
1. Install buku with server support: `pkgs.buku.override { withServer = true; }`
2. Run bukuserver: `bukuserver run --host 127.0.0.1 --port 5001`
3. Observe error

## Error
Traceback (most recent call last):
File ".../bukuserver", line 6, in <module>
from bukuserver.server import cli
File ".../bukuserver/server.py", line 14, in <module>
from flask_admin.theme import Bootstrap4Theme
ModuleNotFoundError: No module named 'flask_admin.theme'

## Root cause
Buku 5.1 requires flask-admin with Bootstrap4Theme support, but nixpkgs provides flask-admin 1.6.1 which doesn't have the `theme` module.

The `theme` module was added in flask-admin 2.0+ according to upstream.

## Bisect
- **Works**: nixpkgs `41e216c0ca66` (buku 5.0)
- **Broken**: nixpkgs `23d72da` (buku 5.1)

## Workaround
Pin to buku 5.0:
```nix
bukuWithServer = (pkgs.buku.override { withServer = true; }).overridePythonAttrs (old: {
  version = "5.0";
  src = pkgs.fetchFromGitHub {
    owner = "jarun";
    repo = "buku";
    rev = "v5.0";
    hash = "sha256-b3j3WLMXl4sXZpIObC+F7RRpo07cwJpAK7lQ7+yIzro=";
  };
});
```
## Proposed fix
Either:
1. Update flask-admin to >= 2.0, OR
2. Downgrade buku to 5.0 until flask-admin is updated, OR
3. Add flask-admin compatibility patch to buku

## Metadata
NixOS version: 25.11
Platform: x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489688
