From: "Henry-Hiles" <henry@henryhiles.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] flutter: fix update script with Lix
Date: Tue, 08 Dec 2026 16:35:02 +0000
Message-ID: <599480.patch.63dac2b514ab@nixpkgs.nixlore.dev>
In-Reply-To: <599480@nixpkgs.nixlore.dev>
References: <599480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599480/commits/63dac2b514abf40fa5fe2f8707dfadaec2e4c313
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tolerate non-UTF-8 build output and Lix's extra "likely URL" line when parsing artifact hashes.
---
 pkgs/development/compilers/flutter/update/update.py | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/update/update.py b/pkgs/development/compilers/flutter/update/update.py
index 34e4b2fbf97c..8be88410380a 100755
--- a/pkgs/development/compilers/flutter/update/update.py
+++ b/pkgs/development/compilers/flutter/update/update.py
@@ -79,6 +79,7 @@ def nix_build_to_fail(code):
         ],
         stderr=subprocess.PIPE,
         text=True,
+        errors="replace",
     )
 
     stderr = ""
@@ -104,7 +105,7 @@ def get_artifact_hashes(flutter_compact_version):
     stderr = nix_build_to_fail(code)
 
     pattern = re.compile(
-        r"/nix/store/.*-flutter-artifacts-(.+?)-(.+?).drv':\n\s+specified: .*\n\s+got:\s+(.+?)\n"
+        r"/nix/store/.*-flutter-artifacts-(.+?)-(.+?).drv':\n(?:\s*likely URL: .*\n)?\s+specified:.*\n\s+got:\s+(.+?)\n"
     )
     matches = pattern.findall(stderr)
     result_dict = {}
