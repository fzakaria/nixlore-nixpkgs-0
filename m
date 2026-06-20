From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sse-starlette: add missing dependency, fix cross
Date: Sat, 20 Jun 2026 02:05:09 +0000
Message-ID: <533476.patch.a96391e09ccd@nixpkgs.nixlore.dev>
In-Reply-To: <533476@nixpkgs.nixlore.dev>
References: <533476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533476/commits/a96391e09ccd265e5e98384db1c20372e910ef70
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `nix-build -A pkgsCross.aarch64-multiplatform.python3Packages.sse-starlette`,
which would previously fail:

> Checking runtime dependencies for sse_starlette-3.2.0-py3-none-any.whl
>   - starlette not installed

In fact, non-cross builds would fail at runtime:

```
$ nix-build --expr 'with import ./. {}; python3.withPackages (ps: [ ps.sse-starlette])'
/nix/store/6v6l4jwpgy2zgd1cwnrgcm2mxlaxiyka-python3-3.13.13-env
$ ./result/bin/python
>>> import sse_starlette
Traceback (most recent call last):
  File "<python-input-0>", line 1, in <module>
    import sse_starlette
  File "/nix/store/6v6l4jwpgy2zgd1cwnrgcm2mxlaxiyka-python3-3.13.13-env/lib/python3.13/site-packages/sse_starlette/__init__.py", line 2, in <module>
    from sse_starlette.sse import EventSourceResponse
  File "/nix/store/6v6l4jwpgy2zgd1cwnrgcm2mxlaxiyka-python3-3.13.13-env/lib/python3.13/site-packages/sse_starlette/sse.py", line 21, in <module>
    from starlette.background import BackgroundTask
ModuleNotFoundError: No module named 'starlette'
```
---
 pkgs/development/python-modules/sse-starlette/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sse-starlette/default.nix b/pkgs/development/python-modules/sse-starlette/default.nix
index 745ec3a2ce79..20c79274d67f 100644
--- a/pkgs/development/python-modules/sse-starlette/default.nix
+++ b/pkgs/development/python-modules/sse-starlette/default.nix
@@ -38,6 +38,7 @@ buildPythonPackage rec {
 
   dependencies = [
     anyio
+    starlette
   ];
 
   optional-dependencies = {
@@ -46,7 +47,6 @@ buildPythonPackage rec {
       aiosqlite
       fastapi
       sqlalchemy
-      starlette
       uvicorn
     ]
     ++ sqlalchemy.optional-dependencies.asyncio;
