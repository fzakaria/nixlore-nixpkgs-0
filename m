From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] nixos/systemd-boot-builder: cache boot_path()
Date: Mon, 29 Sep 2025 13:15:25 +0000
Message-ID: <447173.patch.820d20f8b90c@nixpkgs.nixlore.dev>
In-Reply-To: <447173@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173/commits/820d20f8b90c6b1cedfa5980a24d012e4769246f
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It calls Path.resolve() and is invoked several times per generation for
the same store paths.
---
 .../system/boot/loader/systemd-boot/systemd-boot-builder.py     | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 1d2feb0d3dc9..2a0693f4d237 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -3,6 +3,7 @@ import argparse
 import ctypes
 import datetime
 import errno
+import functools
 import hashlib
 import os
 import re
@@ -330,6 +331,7 @@ def bootspec_from_json(bootspec_json: dict[str, Any]) -> BootSpec:
     )
 
 
+@functools.lru_cache(maxsize=None)
 def boot_path(file: Path) -> Path:
     store_file_path = file.resolve()
     suffix = store_file_path.name
