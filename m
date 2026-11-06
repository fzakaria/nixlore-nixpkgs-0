From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] home-assistant: cache nix-instantiate to slightly speed up execution
Date: Fri, 06 Nov 2026 01:24:21 +0000
Message-ID: <583840.patch.c40277ddeb57@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/c40277ddeb575cf70e5be7b2aaf3eabe58085da1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before: ~1m9s
after: ~51s
---
 pkgs/servers/home-assistant/update-component-packages.py | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/update-component-packages.py b/pkgs/servers/home-assistant/update-component-packages.py
index ec8d4c5e196a..f4b4868b3dca 100755
--- a/pkgs/servers/home-assistant/update-component-packages.py
+++ b/pkgs/servers/home-assistant/update-component-packages.py
@@ -23,7 +23,7 @@ import subprocess
 import sys
 import tarfile
 import tempfile
-from functools import reduce
+from functools import cache, reduce
 from io import BytesIO
 from typing import Any
 from urllib.request import urlopen
@@ -149,6 +149,7 @@ def repository_root() -> str:
 
 
 # For a package attribute and an extra, check if the package exposes it via passthru.optional-dependencies
+@cache
 def has_extra(package: str, extra: str):
     cmd = [
         "nix-instantiate",
