From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: start each nspawn container in its own cgroup
Date: Sun, 29 Nov 2026 21:44:48 +0000
Message-ID: <595168.c7263117827@nixpkgs.nixlore.dev>
In-Reply-To: <595168@nixpkgs.nixlore.dev>
References: <595168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595168#issuecomment-7263117827
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, also ruff seems unhappy:

```
--- test_driver/machine/__init__.py
+++ test_driver/machine/__init__.py
@@ -2169,8 +2169,7 @@
             cgroup.mkdir(exist_ok=True)
         except (OSError, StopIteration):
             return []
-        move_and_exec = (
-            """
+        move_and_exec = """
             import os, sys
             try:
                 with open(sys.argv[1], 'w') as f:
@@ -2179,7 +2178,6 @@
                 pass
             os.execv(sys.argv[2], sys.argv[2:])
             """
-        )
         return [
             sys.executable,
             "-I",

2 files would be reformatted, 27 files already formatted
error: build of '/nix/store/lhplb0rlhqr8rnha0yljdvs0yp5fshj3-nixos-test-driver-1.1.drv' on 'ssh-ng://roflmayr' failed: builder for '/nix/store/lhplb0rlhqr8rnha0yljdvs0yp5fshj3-nixos-test-driver-1.1.drv' failed with exit code 1
error: builder for '/nix/store/lhplb0rlhqr8rnha0yljdvs0yp5fshj3-nixos-test-driver-1.1.drv' failed on remote builder
error: 1 dependencies of derivation '/nix/store/lbxajpfyy0yws3drmq6iy80ylssp6r77-nixos-test-driver-nspawn-unit-cgroup.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2kil0mcgn8svldakpixwjcf5jscixhjk-container-test-run-nspawn-unit-cgroup.drv' failed to build

```
