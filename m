From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] jetbrains: source build updates: write repositories without prefix
Date: Wed, 31 Dec 2025 10:33:37 +0000
Message-ID: <475552.patch.b75611a7267c@nixpkgs.nixlore.dev>
In-Reply-To: <475552@nixpkgs.nixlore.dev>
References: <475552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475552/commits/b75611a7267ca82445ccac15fd59e66eed424282
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2ec9ec575951260d31945099991b216c3d87ce14)
---
 pkgs/applications/editors/jetbrains/source/update.py | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/source/update.py b/pkgs/applications/editors/jetbrains/source/update.py
index 38c54155260e..967ee9f1dca8 100755
--- a/pkgs/applications/editors/jetbrains/source/update.py
+++ b/pkgs/applications/editors/jetbrains/source/update.py
@@ -6,6 +6,7 @@ import pprint
 import pathlib
 import requests
 import json
+import re
 from argparse import ArgumentParser
 from xmltodict import parse
 from json import dump, loads
@@ -69,7 +70,11 @@ def jar_repositories(root_path: str) -> list[str]:
     for option in ensure_is_list(options):
         for item in option['option']:
             if item['@name'] == 'url':
-                repositories.append(item['@value'])
+                repositories.append(
+                    # Remove protocol and cache-redirector server, we only want the original URL. We try both the original
+                    # URL and the URL via the cache-redirector for download in build.nix
+                    re.sub(r'^https?://', '', item['@value']).removeprefix("cache-redirector.jetbrains.com/")
+                )
 
     return repositories
 
