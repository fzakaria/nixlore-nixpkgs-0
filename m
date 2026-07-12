From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylama: mark broken
Date: Sun, 12 Jul 2026 19:55:37 +0000
Message-ID: <541165.c4952551073@nixpkgs.nixlore.dev>
In-Reply-To: <541165@nixpkgs.nixlore.dev>
References: <541165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541165#issuecomment-4952551073
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/pylama/lint/__init__.py b/pylama/lint/__init__.py
index c50dee3..c40d492 100644
--- a/pylama/lint/__init__.py
+++ b/pylama/lint/__init__.py
@@ -7,7 +7,7 @@ from pathlib import Path
 from pkgutil import walk_packages
 from typing import TYPE_CHECKING, Any, Dict, List, Optional, Type
 
-from pkg_resources import iter_entry_points
+from importlib.metadata import entry_points
 
 LINTERS: Dict[str, Type[LinterV2]] = {}
 
@@ -58,7 +58,7 @@ for _, pname, _ in walk_packages([str(Path(__file__).parent)]):  # type: ignore
         pass
 
 # Import installed linters
-for entry in iter_entry_points("pylama.linter"):
+for entry in entry_points(group="pylama.linter"):
     if entry.name not in LINTERS:
         try:
             LINTERS[entry.name] = entry.load()
```

on python-updates in a minute or so.
