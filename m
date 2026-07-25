From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edopro: Fix passthru.updateScript
Date: Sat, 25 Jul 2026 15:45:55 +0000
Message-ID: <545645.patch.5b0fc7e18d16@nixpkgs.nixlore.dev>
In-Reply-To: <545645@nixpkgs.nixlore.dev>
References: <545645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545645/commits/5b0fc7e18d16772149f38354a763b077828b7d06
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub REST API currently returns a tag called "old-core" from 2015 as the first result. Filter that out.

Co-authored-by: Redhawk18 <redhawk76767676@gmail.com>
---
 pkgs/by-name/ed/edopro/update.py | 31 ++++++++++++++++++++++++-------
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ed/edopro/update.py b/pkgs/by-name/ed/edopro/update.py
index f582fe6a9d89..cbb572b72f72 100755
--- a/pkgs/by-name/ed/edopro/update.py
+++ b/pkgs/by-name/ed/edopro/update.py
@@ -1,20 +1,37 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -i python -p nix-prefetch-github python3Packages.githubkit
+#! nix-shell -i python -p nix-prefetch-github python3Packages.githubkit python3Packages.packaging
 import json
 import subprocess
 import sys
 
 from githubkit import GitHub, UnauthAuthStrategy
-from githubkit.versions.latest.models import (
-    Commit,
-    ContentSubmodule,
-    Tag,
-)
+from githubkit.versions.latest.models import Commit, ContentSubmodule, Tag
+from packaging.version import InvalidVersion, Version
 
 DEPS_PATH: str = "./pkgs/by-name/ed/edopro/deps.nix"
 
+
+def parse_tag(parsed_tag_data) -> Version | None:
+    # The GitHub REST API does not guarantee that tags are returned newest-first,
+    # and it also returns non-version tags such as "old-core" from 2015. Parse each
+    # tag as a version so we can drop the ones that aren't versions and sort the rest.
+    try:
+        return Version(parsed_tag_data.name)
+    except InvalidVersion:
+        return None
+
+
 with GitHub(UnauthAuthStrategy()) as github:
-    edopro: Tag = github.rest.repos.list_tags("edo9300", "edopro").parsed_data[0]
+    edopro_tags: list[Tag] = github.rest.repos.list_tags(
+        "edo9300", "edopro"
+    ).parsed_data
+    versioned_tags: list[Tag] = [
+        tag for tag in edopro_tags if parse_tag(tag) is not None
+    ]
+    if not versioned_tags:
+        print("Error: No valid version tags found.", file=sys.stderr)
+        exit(3)
+    edopro: Tag = max(versioned_tags, key=lambda tag: Version(tag.name))
 
     # This dep is not versioned in any way and is why we check below to see if this is a new version.
     irrlicht: Commit = github.rest.repos.list_commits(
