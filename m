From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/qemu-vm: catch virtiofsd shutdown timeout
Date: Thu, 05 Nov 2026 13:49:45 +0000
Message-ID: <583618.patch.e8416d45842a@nixpkgs.nixlore.dev>
In-Reply-To: <583618@nixpkgs.nixlore.dev>
References: <583618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583618/commits/e8416d45842a728a08cfde9e9843d525fdedd2ab
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

asyncio.timeout raises TimeoutError, not subprocess.TimeoutExpired.
---
 .../run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py          | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
index cd2ca3c911d8..9c37369b1bba 100644
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
@@ -2,7 +2,6 @@ import argparse
 import asyncio
 import logging
 import signal
-import subprocess
 from contextlib import AsyncExitStack, asynccontextmanager
 from os import environ
 from pathlib import Path
@@ -47,7 +46,7 @@ async def virtiofsd(virtiofs_dir: Path, tag: str, source: Path, cache: str, flag
                 await proc.communicate()
         except ProcessLookupError:
             pass
-        except subprocess.TimeoutExpired:
+        except TimeoutError:
             logger.warning(
                 f"virtiofsd process for '{tag}' still running after SIGTERM. Killing."
             )
