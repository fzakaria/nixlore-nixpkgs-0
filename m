From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/qemu-vm: clean up virtiofsd on exceptions
Date: Thu, 05 Nov 2026 13:49:44 +0000
Message-ID: <583618.patch.1e937357e683@nixpkgs.nixlore.dev>
In-Reply-To: <583618@nixpkgs.nixlore.dev>
References: <583618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583618/commits/1e937357e68356f33df1b0b4d0bd157c24413cd5
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`yield` may raise an exception too.
---
 .../run_virtiofsd_qemu/__init__.py            | 37 ++++++++++---------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
index 56726f41391d..cd2ca3c911d8 100644
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
@@ -32,26 +32,27 @@ async def virtiofsd(virtiofs_dir: Path, tag: str, source: Path, cache: str, flag
         "--translate-gid=host:65534:0:1",
     )
 
-    loop = asyncio.get_running_loop()
-    while not await loop.run_in_executor(None, lambda: socket_path.exists()):
-        if proc.returncode is not None:
-            fatal_error(f"virtiofsd process for '{tag}' failed to start. Aborting.")
-        await asyncio.sleep(1)
-
-    yield
-
     try:
-        proc.terminate()
-        async with asyncio.timeout(2):
+        loop = asyncio.get_running_loop()
+        while not await loop.run_in_executor(None, lambda: socket_path.exists()):
+            if proc.returncode is not None:
+                fatal_error(f"virtiofsd process for '{tag}' failed to start. Aborting.")
+            await asyncio.sleep(1)
+
+        yield
+    finally:
+        try:
+            proc.terminate()
+            async with asyncio.timeout(2):
+                await proc.communicate()
+        except ProcessLookupError:
+            pass
+        except subprocess.TimeoutExpired:
+            logger.warning(
+                f"virtiofsd process for '{tag}' still running after SIGTERM. Killing."
+            )
+            proc.kill()
             await proc.communicate()
-    except ProcessLookupError:
-        pass
-    except subprocess.TimeoutExpired:
-        logger.warning(
-            f"virtiofsd process for '{tag}' still running after SIGTERM. Killing."
-        )
-        proc.kill()
-        await proc.communicate()
 
 
 def extract_arguments() -> tuple[list[tuple[str, Path, str, str]], list[str]]:
