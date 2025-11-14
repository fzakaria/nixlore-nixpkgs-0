From: "qzylinra" <225773816+qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart: add fetchGitHashesScript
Date: Fri, 14 Nov 2025 01:04:55 +0000
Message-ID: <461421.patch.505f22a47b3a@nixpkgs.nixlore.dev>
In-Reply-To: <461421@nixpkgs.nixlore.dev>
References: <461421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461421/commits/505f22a47b3a65b3374f93f2a368950c7b0371e8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/butterfly/git-hashes.json     | 11 ++++
 pkgs/by-name/bu/butterfly/gitHashes.json      | 11 ----
 pkgs/by-name/bu/butterfly/package.nix         | 33 +++++++++---
 pkgs/by-name/bu/butterfly/update-gitHashes.py | 51 -------------------
 pkgs/by-name/go/gopeed/git-hashes.json        |  5 ++
 pkgs/by-name/go/gopeed/gitHashes.json         |  5 --
 pkgs/by-name/go/gopeed/package.nix            |  2 +-
 pkgs/by-name/go/gopeed/update-gitHashes.py    | 51 -------------------
 pkgs/by-name/go/gopeed/update.sh              |  3 +-
 pkgs/by-name/gp/gpt-box/git-hashes.json       |  7 +++
 pkgs/by-name/gp/gpt-box/gitHashes.json        |  7 ---
 pkgs/by-name/gp/gpt-box/package.nix           | 11 +++-
 pkgs/by-name/gp/gpt-box/update-gitHashes.py   | 51 -------------------
 pkgs/by-name/ka/kazumi/git-hashes.json        | 12 +++++
 pkgs/by-name/ka/kazumi/gitHashes.json         | 12 -----
 pkgs/by-name/ka/kazumi/package.nix            | 24 ++++++---
 pkgs/by-name/ka/kazumi/update-gitHashes.py    | 51 -------------------
 pkgs/by-name/ma/mangayomi/git-hashes.json     |  9 ++++
 pkgs/by-name/ma/mangayomi/gitHashes.json      |  9 ----
 pkgs/by-name/ma/mangayomi/package.nix         |  2 +-
 pkgs/by-name/ma/mangayomi/update-gitHashes.py | 51 -------------------
 pkgs/by-name/ma/mangayomi/update.sh           |  2 +-
 pkgs/by-name/mu/musicpod/git-hashes.json      |  7 +++
 pkgs/by-name/mu/musicpod/gitHashes.json       |  7 ---
 pkgs/by-name/mu/musicpod/package.nix          | 24 ++++++---
 pkgs/by-name/mu/musicpod/update-gitHashes.py  | 51 -------------------
 pkgs/by-name/on/oneanime/git-hashes.json      | 10 ++++
 pkgs/by-name/on/oneanime/gitHashes.json       | 10 ----
 pkgs/by-name/on/oneanime/package.nix          | 11 +++-
 pkgs/by-name/on/oneanime/update-gitHashes.py  | 51 -------------------
 .../ru/rustdesk-flutter/git-hashes.json       | 10 ++++
 .../ru/rustdesk-flutter/gitHashes.json        | 10 ----
 pkgs/by-name/ru/rustdesk-flutter/package.nix  |  2 +-
 pkgs/by-name/sa/saber/git-hashes.json         |  5 ++
 pkgs/by-name/sa/saber/gitHashes.json          |  5 --
 pkgs/by-name/sa/saber/package.nix             | 24 ++++++---
 pkgs/by-name/sa/saber/update-gitHashes.py     | 51 -------------------
 pkgs/by-name/se/server-box/git-hashes.json    | 11 ++++
 pkgs/by-name/se/server-box/gitHashes.json     | 11 ----
 pkgs/by-name/se/server-box/package.nix        | 24 ++++++---
 .../by-name/se/server-box/update-gitHashes.py | 51 -------------------
 pkgs/by-name/si/sideswap/git-hashes.json      |  7 +++
 pkgs/by-name/si/sideswap/gitHashes.json       |  7 ---
 pkgs/by-name/si/sideswap/package.nix          | 29 ++++++++---
 pkgs/by-name/si/sideswap/update-gitHashes.py  | 51 -------------------
 pkgs/by-name/ve/venera/git-hashes.json        | 18 +++++++
 pkgs/by-name/ve/venera/gitHashes.json         | 18 -------
 pkgs/by-name/ve/venera/package.nix            | 24 ++++++---
 pkgs/by-name/ve/venera/update-gitHashes.py    | 51 -------------------
 pkgs/by-name/wi/windsend/git-hashes.json      |  4 ++
 pkgs/by-name/wi/windsend/gitHashes.json       |  4 --
 pkgs/by-name/wi/windsend/package.nix          |  2 +-
 pkgs/by-name/wi/windsend/update-gitHashes.py  | 51 -------------------
 pkgs/by-name/wi/windsend/update.sh            |  2 +-
 pkgs/development/compilers/dart/default.nix   |  1 +
 .../compilers/dart/fetch-git-hashes.py        | 51 +++++++++++++++++++
 56 files changed, 332 insertions(+), 783 deletions(-)
 create mode 100644 pkgs/by-name/bu/butterfly/git-hashes.json
 delete mode 100644 pkgs/by-name/bu/butterfly/gitHashes.json
 delete mode 100755 pkgs/by-name/bu/butterfly/update-gitHashes.py
 create mode 100644 pkgs/by-name/go/gopeed/git-hashes.json
 delete mode 100644 pkgs/by-name/go/gopeed/gitHashes.json
 delete mode 100755 pkgs/by-name/go/gopeed/update-gitHashes.py
 create mode 100644 pkgs/by-name/gp/gpt-box/git-hashes.json
 delete mode 100644 pkgs/by-name/gp/gpt-box/gitHashes.json
 delete mode 100755 pkgs/by-name/gp/gpt-box/update-gitHashes.py
 create mode 100644 pkgs/by-name/ka/kazumi/git-hashes.json
 delete mode 100644 pkgs/by-name/ka/kazumi/gitHashes.json
 delete mode 100755 pkgs/by-name/ka/kazumi/update-gitHashes.py
 create mode 100644 pkgs/by-name/ma/mangayomi/git-hashes.json
 delete mode 100644 pkgs/by-name/ma/mangayomi/gitHashes.json
 delete mode 100755 pkgs/by-name/ma/mangayomi/update-gitHashes.py
 create mode 100644 pkgs/by-name/mu/musicpod/git-hashes.json
 delete mode 100644 pkgs/by-name/mu/musicpod/gitHashes.json
 delete mode 100755 pkgs/by-name/mu/musicpod/update-gitHashes.py
 create mode 100644 pkgs/by-name/on/oneanime/git-hashes.json
 delete mode 100644 pkgs/by-name/on/oneanime/gitHashes.json
 delete mode 100755 pkgs/by-name/on/oneanime/update-gitHashes.py
 create mode 100644 pkgs/by-name/ru/rustdesk-flutter/git-hashes.json
 delete mode 100644 pkgs/by-name/ru/rustdesk-flutter/gitHashes.json
 create mode 100644 pkgs/by-name/sa/saber/git-hashes.json
 delete mode 100644 pkgs/by-name/sa/saber/gitHashes.json
 delete mode 100755 pkgs/by-name/sa/saber/update-gitHashes.py
 create mode 100644 pkgs/by-name/se/server-box/git-hashes.json
 delete mode 100644 pkgs/by-name/se/server-box/gitHashes.json
 delete mode 100755 pkgs/by-name/se/server-box/update-gitHashes.py
 create mode 100644 pkgs/by-name/si/sideswap/git-hashes.json
 delete mode 100644 pkgs/by-name/si/sideswap/gitHashes.json
 delete mode 100755 pkgs/by-name/si/sideswap/update-gitHashes.py
 create mode 100644 pkgs/by-name/ve/venera/git-hashes.json
 delete mode 100644 pkgs/by-name/ve/venera/gitHashes.json
 delete mode 100755 pkgs/by-name/ve/venera/update-gitHashes.py
 create mode 100644 pkgs/by-name/wi/windsend/git-hashes.json
 delete mode 100644 pkgs/by-name/wi/windsend/gitHashes.json
 delete mode 100755 pkgs/by-name/wi/windsend/update-gitHashes.py
 create mode 100755 pkgs/development/compilers/dart/fetch-git-hashes.py

diff --git a/pkgs/by-name/bu/butterfly/git-hashes.json b/pkgs/by-name/bu/butterfly/git-hashes.json
new file mode 100644
index 000000000000..cf69dc3861d5
--- /dev/null
+++ b/pkgs/by-name/bu/butterfly/git-hashes.json
@@ -0,0 +1,11 @@
+{
+  "dart_leap": "sha256-oO5851cIdrW/asgOePxvwUgjn1XchkH9CKJUruvlLYI=",
+  "lw_file_system": "sha256-cnGaTriJI3IEZjUg5sj4VrrG3cxfzBfDzJRkFRIKmu4=",
+  "lw_file_system_api": "sha256-ozp/mJq2o5pzQgFcTWLzG67XgHZRHoIRW+W0QDLCTFM=",
+  "lw_sysapi": "sha256-rs/nC6/uUGXHZ6kzb+RCcvtVP/zSYV9NdrUq+WHLOKQ=",
+  "material_leap": "sha256-cnGaTriJI3IEZjUg5sj4VrrG3cxfzBfDzJRkFRIKmu4=",
+  "networker": "sha256-YqCl/FODv8QZFnz1qVHoJLIioYhcluPiY4pP09MzvNE=",
+  "networker_crypto": "sha256-8I/qBdxxbIse7un4W9MjaifbK7TqsyYrFnIbaTuezo0=",
+  "networker_socket": "sha256-8I/qBdxxbIse7un4W9MjaifbK7TqsyYrFnIbaTuezo0=",
+  "swamp_api": "sha256-74Zr2qUeS8JnWcqqU7zAwaD8ygnni76OuTOwQqobhCk="
+}
diff --git a/pkgs/by-name/bu/butterfly/gitHashes.json b/pkgs/by-name/bu/butterfly/gitHashes.json
deleted file mode 100644
index cf69dc3861d5..000000000000
--- a/pkgs/by-name/bu/butterfly/gitHashes.json
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  "dart_leap": "sha256-oO5851cIdrW/asgOePxvwUgjn1XchkH9CKJUruvlLYI=",
-  "lw_file_system": "sha256-cnGaTriJI3IEZjUg5sj4VrrG3cxfzBfDzJRkFRIKmu4=",
-  "lw_file_system_api": "sha256-ozp/mJq2o5pzQgFcTWLzG67XgHZRHoIRW+W0QDLCTFM=",
-  "lw_sysapi": "sha256-rs/nC6/uUGXHZ6kzb+RCcvtVP/zSYV9NdrUq+WHLOKQ=",
-  "material_leap": "sha256-cnGaTriJI3IEZjUg5sj4VrrG3cxfzBfDzJRkFRIKmu4=",
-  "networker": "sha256-YqCl/FODv8QZFnz1qVHoJLIioYhcluPiY4pP09MzvNE=",
-  "networker_crypto": "sha256-8I/qBdxxbIse7un4W9MjaifbK7TqsyYrFnIbaTuezo0=",
-  "networker_socket": "sha256-8I/qBdxxbIse7un4W9MjaifbK7TqsyYrFnIbaTuezo0=",
-  "swamp_api": "sha256-74Zr2qUeS8JnWcqqU7zAwaD8ygnni76OuTOwQqobhCk="
-}
diff --git a/pkgs/by-name/bu/butterfly/package.nix b/pkgs/by-name/bu/butterfly/package.nix
index e8b779136f3e..fe1de7e14284 100644
--- a/pkgs/by-name/bu/butterfly/package.nix
+++ b/pkgs/by-name/bu/butterfly/package.nix
@@ -6,6 +6,7 @@
   yq-go,
   _experimental-update-script-combinators,
   gitUpdater,
+  dart,
 }:
 
 let
@@ -26,7 +27,7 @@ flutter335.buildFlutterApplication {
 
   sourceRoot = "${src.name}/app";
 
-  gitHashes = lib.importJSON ./gitHashes.json;
+  gitHashes = lib.importJSON ./git-hashes.json;
 
   postInstall = ''
     cp -r linux/debian/usr/share $out/share
@@ -43,14 +44,30 @@ flutter335.buildFlutterApplication {
           yq eval --output-format=json --prettyPrint $src/app/pubspec.lock > "$out"
         '';
     updateScript = _experimental-update-script-combinators.sequence [
-      (gitUpdater {
-        ignoredVersions = ".*(rc|beta).*";
-        rev-prefix = "v";
-      })
-      (_experimental-update-script-combinators.copyAttrOutputToFile "butterfly.pubspecSource" ./pubspec.lock.json)
+      (
+        (gitUpdater {
+          ignoredVersions = ".*(rc|beta).*";
+          rev-prefix = "v";
+        })
+        // {
+          supportedFeatures = [ ];
+        }
+      )
+      (
+        (_experimental-update-script-combinators.copyAttrOutputToFile "butterfly.pubspecSource" ./pubspec.lock.json)
+        // {
+          supportedFeatures = [ ];
+        }
+      )
       {
-        command = [ ./update-gitHashes.py ];
-        supportedFeatures = [ "silent" ];
+        command = [
+          dart.fetchGitHashesScript
+          "--input"
+          ./pubspec.lock.json
+          "--output"
+          ./git-hashes.json
+        ];
+        supportedFeatures = [ ];
       }
     ];
   };
diff --git a/pkgs/by-name/bu/butterfly/update-gitHashes.py b/pkgs/by-name/bu/butterfly/update-gitHashes.py
deleted file mode 100755
index ffa6feb66653..000000000000
--- a/pkgs/by-name/bu/butterfly/update-gitHashes.py
+++ /dev/null
@@ -1,51 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 nix-prefetch-git
-
-import json
-import subprocess
-import sys
-from pathlib import Path
-
-THIS_FOLDER = Path(__file__).parent.resolve()
-PUBSPEC_LOCK = THIS_FOLDER / "pubspec.lock.json"
-GIT_HASHES = THIS_FOLDER / "gitHashes.json"
-
-
-def fetch_git_hash(url: str, rev: str) -> str:
-    result = subprocess.run(
-        ["nix-prefetch-git", "--url", url, "--rev", rev],
-        capture_output=True,
-        text=True,
-        check=True,
-    )
-    return json.loads(result.stdout)["hash"]
-
-
-def main() -> None:
-    if not PUBSPEC_LOCK.exists():
-        sys.exit(1)
-    try:
-        data = json.loads(PUBSPEC_LOCK.read_text())
-    except json.JSONDecodeError:
-        sys.exit(1)
-    output: dict[str, str] = {}
-    for name, info in data.get("packages", {}).items():
-        if info.get("source") != "git":
-            continue
-        desc = info.get("description")
-        if not isinstance(desc, dict):
-            continue
-        url = desc.get("url")
-        rev = desc.get("resolved-ref")
-        if not (isinstance(url, str) and isinstance(rev, str)):
-            continue
-        try:
-            package_hash = fetch_git_hash(url, rev)
-        except subprocess.CalledProcessError:
-            continue
-        output[name] = package_hash
-    GIT_HASHES.write_text(json.dumps(output, indent=2) + "\n")
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/go/gopeed/git-hashes.json b/pkgs/by-name/go/gopeed/git-hashes.json
new file mode 100644
index 000000000000..1e971195c634
--- /dev/null
+++ b/pkgs/by-name/go/gopeed/git-hashes.json
@@ -0,0 +1,5 @@
+{
+  "install_plugin": "sha256-3FM08D2pbtWmitf8R4pAylVqum7IfbWh6pOIEhJdySk=",
+  "permission_handler_windows": "sha256-MRTmuH0MfhGaMEb9bRotimAPRlFyl3ovtJUJ2WK7+DA=",
+  "tray_manager": "sha256-rsvykRadbCRNwJUEAcoFTywwqvx4qvzdUmz7TQFDYP4="
+}
diff --git a/pkgs/by-name/go/gopeed/gitHashes.json b/pkgs/by-name/go/gopeed/gitHashes.json
deleted file mode 100644
index 1e971195c634..000000000000
--- a/pkgs/by-name/go/gopeed/gitHashes.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "install_plugin": "sha256-3FM08D2pbtWmitf8R4pAylVqum7IfbWh6pOIEhJdySk=",
-  "permission_handler_windows": "sha256-MRTmuH0MfhGaMEb9bRotimAPRlFyl3ovtJUJ2WK7+DA=",
-  "tray_manager": "sha256-rsvykRadbCRNwJUEAcoFTywwqvx4qvzdUmz7TQFDYP4="
-}
diff --git a/pkgs/by-name/go/gopeed/package.nix b/pkgs/by-name/go/gopeed/package.nix
index 248d5a200767..c67599bbcb26 100644
--- a/pkgs/by-name/go/gopeed/package.nix
+++ b/pkgs/by-name/go/gopeed/package.nix
@@ -52,7 +52,7 @@ flutter332.buildFlutterApplication {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  gitHashes = lib.importJSON ./gitHashes.json;
+  gitHashes = lib.importJSON ./git-hashes.json;
 
   nativeBuildInputs = [ autoPatchelfHook ];
 
diff --git a/pkgs/by-name/go/gopeed/update-gitHashes.py b/pkgs/by-name/go/gopeed/update-gitHashes.py
deleted file mode 100755
index ffa6feb66653..000000000000
--- a/pkgs/by-name/go/gopeed/update-gitHashes.py
+++ /dev/null
@@ -1,51 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 nix-prefetch-git
-
-import json
-import subprocess
-import sys
-from pathlib import Path
-
-THIS_FOLDER = Path(__file__).parent.resolve()
-PUBSPEC_LOCK = THIS_FOLDER / "pubspec.lock.json"
-GIT_HASHES = THIS_FOLDER / "gitHashes.json"
-
-
-def fetch_git_hash(url: str, rev: str) -> str:
-    result = subprocess.run(
-        ["nix-prefetch-git", "--url", url, "--rev", rev],
-        capture_output=True,
-        text=True,
-        check=True,
-    )
-    return json.loads(result.stdout)["hash"]
-
-
-def main() -> None:
-    if not PUBSPEC_LOCK.exists():
-        sys.exit(1)
-    try:
-        data = json.loads(PUBSPEC_LOCK.read_text())
-    except json.JSONDecodeError:
-        sys.exit(1)
-    output: dict[str, str] = {}
-    for name, info in data.get("packages", {}).items():
-        if info.get("source") != "git":
-            continue
-        desc = info.get("description")
-        if not isinstance(desc, dict):
-            continue
-        url = desc.get("url")
-        rev = desc.get("resolved-ref")
-        if not (isinstance(url, str) and isinstance(rev, str)):
-            continue
-        try:
-            package_hash = fetch_git_hash(url, rev)
-        except subprocess.CalledProcessError:
-            continue
-        output[name] = package_hash
-    GIT_HASHES.write_text(json.dumps(output, indent=2) + "\n")
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/go/gopeed/update.sh b/pkgs/by-name/go/gopeed/update.sh
index 3f6a47799a47..6150079cce3f 100755
--- a/pkgs/by-name/go/gopeed/update.sh
+++ b/pkgs/by-name/go/gopeed/update.sh
@@ -19,4 +19,5 @@ nix-update gopeed.libgopeed
 
 curl --fail --silent https://raw.githubusercontent.com/GopeedLab/gopeed/${latestTag}/ui/flutter/pubspec.lock | yq eval --output-format=json --prettyPrint >$PACKAGE_DIR/pubspec.lock.json
 
-$PACKAGE_DIR/update-gitHashes.py
+$(nix eval --file . dart.fetchGitHashesScript) --input $PACKAGE_DIR/pubspec.lock.json --output $PACKAGE_DIR/git-hashes.json
+
diff --git a/pkgs/by-name/gp/gpt-box/git-hashes.json b/pkgs/by-name/gp/gpt-box/git-hashes.json
new file mode 100644
index 000000000000..4057674c0541
--- /dev/null
+++ b/pkgs/by-name/gp/gpt-box/git-hashes.json
@@ -0,0 +1,7 @@
+{
+  "computer": "sha256-qaD6jn78zDyZBktwJ4WTQa8oCvCWQJOBDaozBVsXNb8=",
+  "fl_build": "sha256-CSKe2yEIisftM0q79HbDTghShirWg02zi9v+hD5R57g=",
+  "fl_lib": "sha256-GFgDSkAI5alBxngm8y8A5oXfWgyuleNjnM4bsgYUlSs=",
+  "flutter_highlight": "sha256-jSATD4Ww5FHEscGNiTN/FE1+iQHzg/XMbsC9f5XcNGw=",
+  "openai_dart": "sha256-FP8J8ul8F68vrEdEZAmzNS921evtRfCIOlV2Aubifaw="
+}
diff --git a/pkgs/by-name/gp/gpt-box/gitHashes.json b/pkgs/by-name/gp/gpt-box/gitHashes.json
deleted file mode 100644
index 4057674c0541..000000000000
--- a/pkgs/by-name/gp/gpt-box/gitHashes.json
+++ /dev/null
@@ -1,7 +0,0 @@
-{
-  "computer": "sha256-qaD6jn78zDyZBktwJ4WTQa8oCvCWQJOBDaozBVsXNb8=",
-  "fl_build": "sha256-CSKe2yEIisftM0q79HbDTghShirWg02zi9v+hD5R57g=",
-  "fl_lib": "sha256-GFgDSkAI5alBxngm8y8A5oXfWgyuleNjnM4bsgYUlSs=",
-  "flutter_highlight": "sha256-jSATD4Ww5FHEscGNiTN/FE1+iQHzg/XMbsC9f5XcNGw=",
-  "openai_dart": "sha256-FP8J8ul8F68vrEdEZAmzNS921evtRfCIOlV2Aubifaw="
-}
diff --git a/pkgs/by-name/gp/gpt-box/package.nix b/pkgs/by-name/gp/gpt-box/package.nix
index 1ff42ea9d5b5..7b674186537d 100644
--- a/pkgs/by-name/gp/gpt-box/package.nix
+++ b/pkgs/by-name/gp/gpt-box/package.nix
@@ -9,6 +9,7 @@
   yq-go,
   _experimental-update-script-combinators,
   nix-update-script,
+  dart,
 }:
 
 let
@@ -27,7 +28,7 @@ flutter329.buildFlutterApplication {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  gitHashes = lib.importJSON ./gitHashes.json;
+  gitHashes = lib.importJSON ./git-hashes.json;
 
   nativeBuildInputs = [
     copyDesktopItems
@@ -74,7 +75,13 @@ flutter329.buildFlutterApplication {
         }
       )
       {
-        command = [ ./update-gitHashes.py ];
+        command = [
+          dart.fetchGitHashesScript
+          "--input"
+          ./pubspec.lock.json
+          "--output"
+          ./git-hashes.json
+        ];
         supportedFeatures = [ ];
       }
     ];
diff --git a/pkgs/by-name/gp/gpt-box/update-gitHashes.py b/pkgs/by-name/gp/gpt-box/update-gitHashes.py
deleted file mode 100755
index ffa6feb66653..000000000000
--- a/pkgs/by-name/gp/gpt-box/update-gitHashes.py
+++ /dev/null
@@ -1,51 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 nix-prefetch-git
-
-import json
-import subprocess
-import sys
-from pathlib import Path
-
-THIS_FOLDER = Path(__file__).parent.resolve()
-PUBSPEC_LOCK = THIS_FOLDER / "pubspec.lock.json"
-GIT_HASHES = THIS_FOLDER / "gitHashes.json"
-
-
-def fetch_git_hash(url: str, rev: str) -> str:
-    result = subprocess.run(
-        ["nix-prefetch-git", "--url", url, "--rev", rev],
-        capture_output=True,
-        text=True,
-        check=True,
-    )
-    return json.loads(result.stdout)["hash"]
-
-
-def main() -> None:
-    if not PUBSPEC_LOCK.exists():
-        sys.exit(1)
-    try:
-        data = json.loads(PUBSPEC_LOCK.read_text())
-    except json.JSONDecodeError:
-        sys.exit(1)
-    output: dict[str, str] = {}
-    for name, info in data.get("packages", {}).items():
-        if info.get("source") != "git":
-            continue
-        desc = info.get("description")
-        if not isinstance(desc, dict):
-            continue
-        url = desc.get("url")
-        rev = desc.get("resolved-ref")
-        if not (isinstance(url, str) and isinstance(rev, str)):
-            continue
-        try:
-            package_hash = fetch_git_hash(url, rev)
-        except subprocess.CalledProcessError:
-            continue
-        output[name] = package_hash
-    GIT_HASHES.write_text(json.dumps(output, indent=2) + "\n")
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/ka/kazumi/git-hashes.json b/pkgs/by-name/ka/kazumi/git-hashes.json
new file mode 100644
index 000000000000..c028319e7336
--- /dev/null
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -0,0 +1,12 @@
+{
+  "desktop_webview_window": "sha256-l5n57iKLgsH4TaBYRaTDEPznzljI0jfOGcvxyYcIW6M=",
+  "media_kit": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
+  "media_kit_libs_android_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
+  "media_kit_libs_ios_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
+  "media_kit_libs_linux": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
+  "media_kit_libs_macos_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
+  "media_kit_libs_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
+  "media_kit_libs_windows_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
+  "media_kit_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
+  "webview_windows": "sha256-6Uk4H2SYhjrs1+/27FmlWopDyM09Mc7SqFJ4syg3dDU="
+}
diff --git a/pkgs/by-name/ka/kazumi/gitHashes.json b/pkgs/by-name/ka/kazumi/gitHashes.json
deleted file mode 100644
index c028319e7336..000000000000
--- a/pkgs/by-name/ka/kazumi/gitHashes.json
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  "desktop_webview_window": "sha256-l5n57iKLgsH4TaBYRaTDEPznzljI0jfOGcvxyYcIW6M=",
-  "media_kit": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
-  "media_kit_libs_android_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
-  "media_kit_libs_ios_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
-  "media_kit_libs_linux": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
-  "media_kit_libs_macos_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
-  "media_kit_libs_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
-  "media_kit_libs_windows_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
-  "media_kit_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
-  "webview_windows": "sha256-6Uk4H2SYhjrs1+/27FmlWopDyM09Mc7SqFJ4syg3dDU="
-}
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index e07ac3fe0ef5..7599e1c8dab9 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -11,9 +11,10 @@
   mpv-unwrapped,
   webkitgtk_4_1,
   _experimental-update-script-combinators,
-  gitUpdater,
+  nix-update-script,
   runCommand,
   yq-go,
+  dart,
 }:
 
 let
@@ -32,7 +33,7 @@ flutter338.buildFlutterApplication {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  gitHashes = lib.importJSON ./gitHashes.json;
+  gitHashes = lib.importJSON ./git-hashes.json;
 
   customSourceBuilders = {
     # unofficial media_kit_libs_linux
@@ -114,11 +115,22 @@ flutter338.buildFlutterApplication {
           yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
         '';
     updateScript = _experimental-update-script-combinators.sequence [
-      (gitUpdater { })
-      (_experimental-update-script-combinators.copyAttrOutputToFile "kazumi.pubspecSource" ./pubspec.lock.json)
+      (nix-update-script { })
+      (
+        (_experimental-update-script-combinators.copyAttrOutputToFile "kazumi.pubspecSource" ./pubspec.lock.json)
+        // {
+          supportedFeatures = [ ];
+        }
+      )
       {
-        command = [ ./update-gitHashes.py ];
-        supportedFeatures = [ "silent" ];
+        command = [
+          dart.fetchGitHashesScript
+          "--input"
+          ./pubspec.lock.json
+          "--output"
+          ./git-hashes.json
+        ];
+        supportedFeatures = [ ];
       }
     ];
   };
diff --git a/pkgs/by-name/ka/kazumi/update-gitHashes.py b/pkgs/by-name/ka/kazumi/update-gitHashes.py
deleted file mode 100755
index ffa6feb66653..000000000000
--- a/pkgs/by-name/ka/kazumi/update-gitHashes.py
+++ /dev/null
@@ -1,51 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 nix-prefetch-git
-
-import json
-import subprocess
-import sys
-from pathlib import Path
-
-THIS_FOLDER = Path(__file__).parent.resolve()
-PUBSPEC_LOCK = THIS_FOLDER / "pubspec.lock.json"
-GIT_HASHES = THIS_FOLDER / "gitHashes.json"
-
-
-def fetch_git_hash(url: str, rev: str) -> str:
-    result = subprocess.run(
-        ["nix-prefetch-git", "--url", url, "--rev", rev],
-        capture_output=True,
-        text=True,
-        check=True,
-    )
-    return json.loads(result.stdout)["hash"]
-
-
-def main() -> None:
-    if not PUBSPEC_LOCK.exists():
-        sys.exit(1)
-    try:
-        data = json.loads(PUBSPEC_LOCK.read_text())
-    except json.JSONDecodeError:
-        sys.exit(1)
-    output: dict[str, str] = {}
-    for name, info in data.get("packages", {}).items():
-        if info.get("source") != "git":
-            continue
-        desc = info.get("description")
-        if not isinstance(desc, dict):
-            continue
-        url = desc.get("url")
-        rev = desc.get("resolved-ref")
-        if not (isinstance(url, str) and isinstance(rev, str)):
-            continue
-        try:
-            package_hash = fetch_git_hash(url, rev)
-        except subprocess.CalledProcessError:
-            continue
-        output[name] = package_hash
-    GIT_HASHES.write_text(json.dumps(output, indent=2) + "\n")
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/ma/mangayomi/git-hashes.json b/pkgs/by-name/ma/mangayomi/git-hashes.json
new file mode 100644
index 000000000000..3b9796b59fc0
--- /dev/null
+++ b/pkgs/by-name/ma/mangayomi/git-hashes.json
@@ -0,0 +1,9 @@
+{
+  "desktop_webview_window": "sha256-wRxQPlJZZe4t2C6+G5dMx3+w8scxWENLwII08dlZ4IA=",
+  "epubx": "sha256-Rf9zaabPvP7D4NgyJ+LpSB8zHjBvhq2wE0p9Sy7uOXM=",
+  "flutter_discord_rpc_fork": "sha256-JXeYicEiEIFCDIgHNa3zqrwsy05qBeFvdihghi/3tRs=",
+  "flutter_qjs": "sha256-uF3+lQyc6oXWjg9xm8PVXRNZ3AXrw7+FH/lPIQPzaJY=",
+  "flutter_web_auth_2": "sha256-3aci73SP8eXg6++IQTQoyS+erUUuSiuXymvR32sxHFw=",
+  "media_kit_video": "sha256-t8lqS44lylLhMyvlY5G1k7EXfpDq8WshBVg8D/z0Hbc=",
+  "re_editor": "sha256-alfzTs9lUHTsaZgXADb1X3T4ZB6KrhIEeGY0wuvZJtU="
+}
diff --git a/pkgs/by-name/ma/mangayomi/gitHashes.json b/pkgs/by-name/ma/mangayomi/gitHashes.json
deleted file mode 100644
index 3b9796b59fc0..000000000000
--- a/pkgs/by-name/ma/mangayomi/gitHashes.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "desktop_webview_window": "sha256-wRxQPlJZZe4t2C6+G5dMx3+w8scxWENLwII08dlZ4IA=",
-  "epubx": "sha256-Rf9zaabPvP7D4NgyJ+LpSB8zHjBvhq2wE0p9Sy7uOXM=",
-  "flutter_discord_rpc_fork": "sha256-JXeYicEiEIFCDIgHNa3zqrwsy05qBeFvdihghi/3tRs=",
-  "flutter_qjs": "sha256-uF3+lQyc6oXWjg9xm8PVXRNZ3AXrw7+FH/lPIQPzaJY=",
-  "flutter_web_auth_2": "sha256-3aci73SP8eXg6++IQTQoyS+erUUuSiuXymvR32sxHFw=",
-  "media_kit_video": "sha256-t8lqS44lylLhMyvlY5G1k7EXfpDq8WshBVg8D/z0Hbc=",
-  "re_editor": "sha256-alfzTs9lUHTsaZgXADb1X3T4ZB6KrhIEeGY0wuvZJtU="
-}
diff --git a/pkgs/by-name/ma/mangayomi/package.nix b/pkgs/by-name/ma/mangayomi/package.nix
index f6660267dac9..b24c91e2e89c 100644
--- a/pkgs/by-name/ma/mangayomi/package.nix
+++ b/pkgs/by-name/ma/mangayomi/package.nix
@@ -117,7 +117,7 @@ flutter332.buildFlutterApplication {
       };
   };
 
-  gitHashes = lib.importJSON ./gitHashes.json;
+  gitHashes = lib.importJSON ./git-hashes.json;
 
   nativeBuildInputs = [ copyDesktopItems ];
 
diff --git a/pkgs/by-name/ma/mangayomi/update-gitHashes.py b/pkgs/by-name/ma/mangayomi/update-gitHashes.py
deleted file mode 100755
index ffa6feb66653..000000000000
--- a/pkgs/by-name/ma/mangayomi/update-gitHashes.py
+++ /dev/null
@@ -1,51 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 nix-prefetch-git
-
-import json
-import subprocess
-import sys
-from pathlib import Path
-
-THIS_FOLDER = Path(__file__).parent.resolve()
-PUBSPEC_LOCK = THIS_FOLDER / "pubspec.lock.json"
-GIT_HASHES = THIS_FOLDER / "gitHashes.json"
-
-
-def fetch_git_hash(url: str, rev: str) -> str:
-    result = subprocess.run(
-        ["nix-prefetch-git", "--url", url, "--rev", rev],
-        capture_output=True,
-        text=True,
-        check=True,
-    )
-    return json.loads(result.stdout)["hash"]
-
-
-def main() -> None:
-    if not PUBSPEC_LOCK.exists():
-        sys.exit(1)
-    try:
-        data = json.loads(PUBSPEC_LOCK.read_text())
-    except json.JSONDecodeError:
-        sys.exit(1)
-    output: dict[str, str] = {}
-    for name, info in data.get("packages", {}).items():
-        if info.get("source") != "git":
-            continue
-        desc = info.get("description")
-        if not isinstance(desc, dict):
-            continue
-        url = desc.get("url")
-        rev = desc.get("resolved-ref")
-        if not (isinstance(url, str) and isinstance(rev, str)):
-            continue
-        try:
-            package_hash = fetch_git_hash(url, rev)
-        except subprocess.CalledProcessError:
-            continue
-        output[name] = package_hash
-    GIT_HASHES.write_text(json.dumps(output, indent=2) + "\n")
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/ma/mangayomi/update.sh b/pkgs/by-name/ma/mangayomi/update.sh
index 517dc161240a..a3a0b9a2849a 100755
--- a/pkgs/by-name/ma/mangayomi/update.sh
+++ b/pkgs/by-name/ma/mangayomi/update.sh
@@ -19,4 +19,4 @@ nix-update --subpackage rustDep mangayomi
 
 curl -sL https://raw.githubusercontent.com/kodjodevf/mangayomi/${latestTag}/pubspec.lock | yq . >$PACKAGE_DIR/pubspec.lock.json
 
-$PACKAGE_DIR/update-gitHashes.py
+$(nix eval --file . dart.fetchGitHashesScript) --input $PACKAGE_DIR/pubspec.lock.json --output $PACKAGE_DIR/git-hashes.json
diff --git a/pkgs/by-name/mu/musicpod/git-hashes.json b/pkgs/by-name/mu/musicpod/git-hashes.json
new file mode 100644
index 000000000000..342d8dbac2f0
--- /dev/null
+++ b/pkgs/by-name/mu/musicpod/git-hashes.json
@@ -0,0 +1,7 @@
+{
+  "audio_service_mpris": "sha256-QRZ4a3w4MZP8/A4yXzP4P9FPwEVNXlntmBwE8I+s2Kk=",
+  "media_kit": "sha256-If5f1+mH8+A2loffIDNw5D6uLVBQNOZcFlXmuNA5u9o=",
+  "media_kit_libs_video": "sha256-If5f1+mH8+A2loffIDNw5D6uLVBQNOZcFlXmuNA5u9o=",
+  "media_kit_video": "sha256-If5f1+mH8+A2loffIDNw5D6uLVBQNOZcFlXmuNA5u9o=",
+  "phoenix_theme": "sha256-TZBHJWUdxvlZJG5xWNuO7YfTZJ5ci8iNUsenEtgZluU="
+}
diff --git a/pkgs/by-name/mu/musicpod/gitHashes.json b/pkgs/by-name/mu/musicpod/gitHashes.json
deleted file mode 100644
index 342d8dbac2f0..000000000000
--- a/pkgs/by-name/mu/musicpod/gitHashes.json
+++ /dev/null
@@ -1,7 +0,0 @@
-{
-  "audio_service_mpris": "sha256-QRZ4a3w4MZP8/A4yXzP4P9FPwEVNXlntmBwE8I+s2Kk=",
-  "media_kit": "sha256-If5f1+mH8+A2loffIDNw5D6uLVBQNOZcFlXmuNA5u9o=",
-  "media_kit_libs_video": "sha256-If5f1+mH8+A2loffIDNw5D6uLVBQNOZcFlXmuNA5u9o=",
-  "media_kit_video": "sha256-If5f1+mH8+A2loffIDNw5D6uLVBQNOZcFlXmuNA5u9o=",
-  "phoenix_theme": "sha256-TZBHJWUdxvlZJG5xWNuO7YfTZJ5ci8iNUsenEtgZluU="
-}
diff --git a/pkgs/by-name/mu/musicpod/package.nix b/pkgs/by-name/mu/musicpod/package.nix
index 734e59c6c205..ba206a778e0c 100644
--- a/pkgs/by-name/mu/musicpod/package.nix
+++ b/pkgs/by-name/mu/musicpod/package.nix
@@ -11,7 +11,8 @@
   runCommand,
   _experimental-update-script-combinators,
   yq,
-  gitUpdater,
+  nix-update-script,
+  dart,
 }:
 
 flutter335.buildFlutterApplication rec {
@@ -32,7 +33,7 @@ flutter335.buildFlutterApplication rec {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  gitHashes = lib.importJSON ./gitHashes.json;
+  gitHashes = lib.importJSON ./git-hashes.json;
 
   buildInputs = [
     alsa-lib
@@ -59,11 +60,22 @@ flutter335.buildFlutterApplication rec {
           cat $src/pubspec.lock | yq > $out
         '';
     updateScript = _experimental-update-script-combinators.sequence [
-      (gitUpdater { rev-prefix = "v"; })
-      (_experimental-update-script-combinators.copyAttrOutputToFile "musicpod.pubspecSource" ./pubspec.lock.json)
+      (nix-update-script { })
+      (
+        (_experimental-update-script-combinators.copyAttrOutputToFile "musicpod.pubspecSource" ./pubspec.lock.json)
+        // {
+          supportedFeatures = [ ];
+        }
+      )
       {
-        command = [ ./update-gitHashes.py ];
-        supportedFeatures = [ "silent" ];
+        command = [
+          dart.fetchGitHashesScript
+          "--input"
+          ./pubspec.lock.json
+          "--output"
+          ./git-hashes.json
+        ];
+        supportedFeatures = [ ];
       }
     ];
   };
diff --git a/pkgs/by-name/mu/musicpod/update-gitHashes.py b/pkgs/by-name/mu/musicpod/update-gitHashes.py
deleted file mode 100755
index ffa6feb66653..000000000000
--- a/pkgs/by-name/mu/musicpod/update-gitHashes.py
+++ /dev/null
@@ -1,51 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 nix-prefetch-git
-
-import json
-import subprocess
-import sys
-from pathlib import Path
-
-THIS_FOLDER = Path(__file__).parent.resolve()
-PUBSPEC_LOCK = THIS_FOLDER / "pubspec.lock.json"
-GIT_HASHES = THIS_FOLDER / "gitHashes.json"
-
-
-def fetch_git_hash(url: str, rev: str) -> str:
-    result = subprocess.run(
-        ["nix-prefetch-git", "--url", url, "--rev", rev],
-        capture_output=True,
-        text=True,
-        check=True,
-    )
-    return json.loads(result.stdout)["hash"]
-
-
-def main() -> None:
-    if not PUBSPEC_LOCK.exists():
-        sys.exit(1)
-    try:
-        data = json.loads(PUBSPEC_LOCK.read_text())
-    except json.JSONDecodeError:
-        sys.exit(1)
-    output: dict[str, str] = {}
-    for name, info in data.get("packages", {}).items():
-        if info.get("source") != "git":
-            continue
-        desc = info.get("description")
-        if not isinstance(desc, dict):
-            continue
-        url = desc.get("url")
-        rev = desc.get("resolved-ref")
-        if not (isinstance(url, str) and isinstance(rev, str)):
-            continue
-        try:
-            package_hash = fetch_git_hash(url, rev)
-        except subprocess.CalledProcessError:
-            continue
-        output[name] = package_hash
-    GIT_HASHES.write_text(json.dumps(output, indent=2) + "\n")
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/on/oneanime/git-hashes.json b/pkgs/by-name/on/oneanime/git-hashes.json
new file mode 100644
index 000000000000..eec2874f8e55
--- /dev/null
+++ b/pkgs/by-name/on/oneanime/git-hashes.json
@@ -0,0 +1,10 @@
+{
+  "media_kit": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
+  "media_kit_libs_android_video": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
+  "media_kit_libs_ios_video": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
+  "media_kit_libs_linux": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
+  "media_kit_libs_macos_video": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
+  "media_kit_libs_video": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
+  "media_kit_libs_windows_video": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
+  "media_kit_video": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY="
+}
diff --git a/pkgs/by-name/on/oneanime/gitHashes.json b/pkgs/by-name/on/oneanime/gitHashes.json
deleted file mode 100644
index eec2874f8e55..000000000000
--- a/pkgs/by-name/on/oneanime/gitHashes.json
+++ /dev/null
@@ -1,10 +0,0 @@
-{
-  "media_kit": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
-  "media_kit_libs_android_video": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
-  "media_kit_libs_ios_video": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
-  "media_kit_libs_linux": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
-  "media_kit_libs_macos_video": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
-  "media_kit_libs_video": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
-  "media_kit_libs_windows_video": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY=",
-  "media_kit_video": "sha256-nzbpzzc/39qvnjkX5d3tfOE/dG0C7Wgr93Ru3cA2CmY="
-}
diff --git a/pkgs/by-name/on/oneanime/package.nix b/pkgs/by-name/on/oneanime/package.nix
index ba3446388ecc..a4a910653370 100644
--- a/pkgs/by-name/on/oneanime/package.nix
+++ b/pkgs/by-name/on/oneanime/package.nix
@@ -17,6 +17,7 @@
   yq-go,
   _experimental-update-script-combinators,
   nix-update-script,
+  dart,
 }:
 
 let
@@ -75,7 +76,7 @@ flutter335.buildFlutterApplication {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  gitHashes = lib.importJSON ./gitHashes.json;
+  gitHashes = lib.importJSON ./git-hashes.json;
 
   customSourceBuilders = {
     # unofficial media_kit_libs_linux
@@ -166,7 +167,13 @@ flutter335.buildFlutterApplication {
         }
       )
       {
-        command = [ ./update-gitHashes.py ];
+        command = [
+          dart.fetchGitHashesScript
+          "--input"
+          ./pubspec.lock.json
+          "--output"
+          ./git-hashes.json
+        ];
         supportedFeatures = [ ];
       }
     ];
diff --git a/pkgs/by-name/on/oneanime/update-gitHashes.py b/pkgs/by-name/on/oneanime/update-gitHashes.py
deleted file mode 100755
index ffa6feb66653..000000000000
--- a/pkgs/by-name/on/oneanime/update-gitHashes.py
+++ /dev/null
@@ -1,51 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 nix-prefetch-git
-
-import json
-import subprocess
-import sys
-from pathlib import Path
-
-THIS_FOLDER = Path(__file__).parent.resolve()
-PUBSPEC_LOCK = THIS_FOLDER / "pubspec.lock.json"
-GIT_HASHES = THIS_FOLDER / "gitHashes.json"
-
-
-def fetch_git_hash(url: str, rev: str) -> str:
-    result = subprocess.run(
-        ["nix-prefetch-git", "--url", url, "--rev", rev],
-        capture_output=True,
-        text=True,
-        check=True,
-    )
-    return json.loads(result.stdout)["hash"]
-
-
-def main() -> None:
-    if not PUBSPEC_LOCK.exists():
-        sys.exit(1)
-    try:
-        data = json.loads(PUBSPEC_LOCK.read_text())
-    except json.JSONDecodeError:
-        sys.exit(1)
-    output: dict[str, str] = {}
-    for name, info in data.get("packages", {}).items():
-        if info.get("source") != "git":
-            continue
-        desc = info.get("description")
-        if not isinstance(desc, dict):
-            continue
-        url = desc.get("url")
-        rev = desc.get("resolved-ref")
-        if not (isinstance(url, str) and isinstance(rev, str)):
-            continue
-        try:
-            package_hash = fetch_git_hash(url, rev)
-        except subprocess.CalledProcessError:
-            continue
-        output[name] = package_hash
-    GIT_HASHES.write_text(json.dumps(output, indent=2) + "\n")
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/ru/rustdesk-flutter/git-hashes.json b/pkgs/by-name/ru/rustdesk-flutter/git-hashes.json
new file mode 100644
index 000000000000..4fcdba63036a
--- /dev/null
+++ b/pkgs/by-name/ru/rustdesk-flutter/git-hashes.json
@@ -0,0 +1,10 @@
+{
+  "dash_chat_2": "sha256-J5Bc6CeCoRGN870aNEVJ2dkQNb+LOIZetfG2Dsfz5Ow=",
+  "desktop_multi_window": "sha256-NOe0jMcH02c0TDTtv62OMTR/qDPnRQrRe73vXDuEq8Q=",
+  "dynamic_layouts": "sha256-eFp1YVI6vI2HRgtE5nTqGZIylB226H0O8kuxy9ypuf8=",
+  "flutter_gpu_texture_renderer": "sha256-EZa1FOMbcwdVs/m0vsUvlHv+MifPby4I97ZFe1bqmwQ=",
+  "texture_rgba_renderer": "sha256-V/bmT/5x+Bt7kdjLTkgkoXdBcFVXxPyp9kIUhf+Rnt4=",
+  "uni_links": "sha256-O2BgNwu5HFRQyaNkskWHORx8pZhdwEjtljvw1+zFzfo=",
+  "window_manager": "sha256-40mwj4D8W2xW8C7RshTjOhelOiLPM7uU9rsF4NvQn8c=",
+  "window_size": "sha256-XelNtp7tpZ91QCEcvewVphNUtgQX7xrp5QP0oFo6DgM="
+}
diff --git a/pkgs/by-name/ru/rustdesk-flutter/gitHashes.json b/pkgs/by-name/ru/rustdesk-flutter/gitHashes.json
deleted file mode 100644
index 4fcdba63036a..000000000000
--- a/pkgs/by-name/ru/rustdesk-flutter/gitHashes.json
+++ /dev/null
@@ -1,10 +0,0 @@
-{
-  "dash_chat_2": "sha256-J5Bc6CeCoRGN870aNEVJ2dkQNb+LOIZetfG2Dsfz5Ow=",
-  "desktop_multi_window": "sha256-NOe0jMcH02c0TDTtv62OMTR/qDPnRQrRe73vXDuEq8Q=",
-  "dynamic_layouts": "sha256-eFp1YVI6vI2HRgtE5nTqGZIylB226H0O8kuxy9ypuf8=",
-  "flutter_gpu_texture_renderer": "sha256-EZa1FOMbcwdVs/m0vsUvlHv+MifPby4I97ZFe1bqmwQ=",
-  "texture_rgba_renderer": "sha256-V/bmT/5x+Bt7kdjLTkgkoXdBcFVXxPyp9kIUhf+Rnt4=",
-  "uni_links": "sha256-O2BgNwu5HFRQyaNkskWHORx8pZhdwEjtljvw1+zFzfo=",
-  "window_manager": "sha256-40mwj4D8W2xW8C7RshTjOhelOiLPM7uU9rsF4NvQn8c=",
-  "window_size": "sha256-XelNtp7tpZ91QCEcvewVphNUtgQX7xrp5QP0oFo6DgM="
-}
diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index 1544b0e838f0..23617a6a1bf3 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -81,7 +81,7 @@ flutter329.buildFlutterApplication rec {
   sourceRoot = "${src.name}/flutter";
   # curl https://raw.githubusercontent.com/rustdesk/rustdesk/1.4.1/flutter/pubspec.lock | yq > pubspec.lock.json
   pubspecLock = lib.importJSON ./pubspec.lock.json;
-  gitHashes = lib.importJSON ./gitHashes.json;
+  gitHashes = lib.importJSON ./git-hashes.json;
 
   # Configure the Rust build
   cargoRoot = "..";
diff --git a/pkgs/by-name/sa/saber/git-hashes.json b/pkgs/by-name/sa/saber/git-hashes.json
new file mode 100644
index 000000000000..caa97b756568
--- /dev/null
+++ b/pkgs/by-name/sa/saber/git-hashes.json
@@ -0,0 +1,5 @@
+{
+  "flutter_secure_storage_linux": "sha256-cFNHW7dAaX8BV7arwbn68GgkkBeiAgPfhMOAFSJWlyY=",
+  "receive_sharing_intent": "sha256-8D5ZENARPZ7FGrdIErxOoV3Ao35/XoQ2tleegI42ZUY=",
+  "yaru": "sha256-1sx2jtU6TXtzdGQn14dGZUszxqRBAEJkuEM5mDG7cR4="
+}
diff --git a/pkgs/by-name/sa/saber/gitHashes.json b/pkgs/by-name/sa/saber/gitHashes.json
deleted file mode 100644
index caa97b756568..000000000000
--- a/pkgs/by-name/sa/saber/gitHashes.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "flutter_secure_storage_linux": "sha256-cFNHW7dAaX8BV7arwbn68GgkkBeiAgPfhMOAFSJWlyY=",
-  "receive_sharing_intent": "sha256-8D5ZENARPZ7FGrdIErxOoV3Ao35/XoQ2tleegI42ZUY=",
-  "yaru": "sha256-1sx2jtU6TXtzdGQn14dGZUszxqRBAEJkuEM5mDG7cR4="
-}
diff --git a/pkgs/by-name/sa/saber/package.nix b/pkgs/by-name/sa/saber/package.nix
index ce23e0efe3b3..4f87c815fd7c 100644
--- a/pkgs/by-name/sa/saber/package.nix
+++ b/pkgs/by-name/sa/saber/package.nix
@@ -13,7 +13,8 @@
   runCommand,
   yq-go,
   _experimental-update-script-combinators,
-  gitUpdater,
+  nix-update-script,
+  dart,
 }:
 
 let
@@ -36,7 +37,7 @@ flutter335.buildFlutterApplication {
   pname = "saber";
   inherit version src;
 
-  gitHashes = lib.importJSON ./gitHashes.json;
+  gitHashes = lib.importJSON ./git-hashes.json;
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
@@ -83,11 +84,22 @@ flutter335.buildFlutterApplication {
           yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
         '';
     updateScript = _experimental-update-script-combinators.sequence [
-      (gitUpdater { rev-prefix = "v"; })
-      (_experimental-update-script-combinators.copyAttrOutputToFile "saber.pubspecSource" ./pubspec.lock.json)
+      (nix-update-script { })
+      (
+        (_experimental-update-script-combinators.copyAttrOutputToFile "saber.pubspecSource" ./pubspec.lock.json)
+        // {
+          supportedFeatures = [ ];
+        }
+      )
       {
-        command = [ ./update-gitHashes.py ];
-        supportedFeatures = [ "silent" ];
+        command = [
+          dart.fetchGitHashesScript
+          "--input"
+          ./pubspec.lock.json
+          "--output"
+          ./git-hashes.json
+        ];
+        supportedFeatures = [ ];
       }
     ];
   };
diff --git a/pkgs/by-name/sa/saber/update-gitHashes.py b/pkgs/by-name/sa/saber/update-gitHashes.py
deleted file mode 100755
index ffa6feb66653..000000000000
--- a/pkgs/by-name/sa/saber/update-gitHashes.py
+++ /dev/null
@@ -1,51 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 nix-prefetch-git
-
-import json
-import subprocess
-import sys
-from pathlib import Path
-
-THIS_FOLDER = Path(__file__).parent.resolve()
-PUBSPEC_LOCK = THIS_FOLDER / "pubspec.lock.json"
-GIT_HASHES = THIS_FOLDER / "gitHashes.json"
-
-
-def fetch_git_hash(url: str, rev: str) -> str:
-    result = subprocess.run(
-        ["nix-prefetch-git", "--url", url, "--rev", rev],
-        capture_output=True,
-        text=True,
-        check=True,
-    )
-    return json.loads(result.stdout)["hash"]
-
-
-def main() -> None:
-    if not PUBSPEC_LOCK.exists():
-        sys.exit(1)
-    try:
-        data = json.loads(PUBSPEC_LOCK.read_text())
-    except json.JSONDecodeError:
-        sys.exit(1)
-    output: dict[str, str] = {}
-    for name, info in data.get("packages", {}).items():
-        if info.get("source") != "git":
-            continue
-        desc = info.get("description")
-        if not isinstance(desc, dict):
-            continue
-        url = desc.get("url")
-        rev = desc.get("resolved-ref")
-        if not (isinstance(url, str) and isinstance(rev, str)):
-            continue
-        try:
-            package_hash = fetch_git_hash(url, rev)
-        except subprocess.CalledProcessError:
-            continue
-        output[name] = package_hash
-    GIT_HASHES.write_text(json.dumps(output, indent=2) + "\n")
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/se/server-box/git-hashes.json b/pkgs/by-name/se/server-box/git-hashes.json
new file mode 100644
index 000000000000..a10caf0c8b05
--- /dev/null
+++ b/pkgs/by-name/se/server-box/git-hashes.json
@@ -0,0 +1,11 @@
+{
+  "circle_chart": "sha256-BcnL/hRf+Yv2U8Nkl7pc8BtncBW+M2by86jO5IbFIRk=",
+  "computer": "sha256-qaD6jn78zDyZBktwJ4WTQa8oCvCWQJOBDaozBVsXNb8=",
+  "dartssh2": "sha256-Bl5eLrYU2YnpRcleff3wVXiTS9wuo2A1neiLUClvbGU=",
+  "fl_build": "sha256-e2BUk4WmwFzFrA2iHg4dG8fRqWhNt8KFuTEZgWL7H4g=",
+  "fl_lib": "sha256-0Dg21LBVIyTH5MLt/v+kGzfOK8PFVYfNiK6P/jcy2jI=",
+  "gtk": "sha256-nt7d2MvIfizxezWhQNm2/yHEzYuPKDvfHGM9Bnq3f04=",
+  "plain_notification_token": "sha256-Cy1/S8bAtKCBnjfDEeW4Q2nP4jtwyCstAC1GH1efu8I=",
+  "watch_connectivity": "sha256-9TyuElr0PNoiUvbSTOakdw1/QwWp6J2GAwzVHsgYWtM=",
+  "xterm": "sha256-ujR2aRB9TbaSoGB0vmx75X6683f/tu+Ptj+BFJ2WWVs="
+}
diff --git a/pkgs/by-name/se/server-box/gitHashes.json b/pkgs/by-name/se/server-box/gitHashes.json
deleted file mode 100644
index a10caf0c8b05..000000000000
--- a/pkgs/by-name/se/server-box/gitHashes.json
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  "circle_chart": "sha256-BcnL/hRf+Yv2U8Nkl7pc8BtncBW+M2by86jO5IbFIRk=",
-  "computer": "sha256-qaD6jn78zDyZBktwJ4WTQa8oCvCWQJOBDaozBVsXNb8=",
-  "dartssh2": "sha256-Bl5eLrYU2YnpRcleff3wVXiTS9wuo2A1neiLUClvbGU=",
-  "fl_build": "sha256-e2BUk4WmwFzFrA2iHg4dG8fRqWhNt8KFuTEZgWL7H4g=",
-  "fl_lib": "sha256-0Dg21LBVIyTH5MLt/v+kGzfOK8PFVYfNiK6P/jcy2jI=",
-  "gtk": "sha256-nt7d2MvIfizxezWhQNm2/yHEzYuPKDvfHGM9Bnq3f04=",
-  "plain_notification_token": "sha256-Cy1/S8bAtKCBnjfDEeW4Q2nP4jtwyCstAC1GH1efu8I=",
-  "watch_connectivity": "sha256-9TyuElr0PNoiUvbSTOakdw1/QwWp6J2GAwzVHsgYWtM=",
-  "xterm": "sha256-ujR2aRB9TbaSoGB0vmx75X6683f/tu+Ptj+BFJ2WWVs="
-}
diff --git a/pkgs/by-name/se/server-box/package.nix b/pkgs/by-name/se/server-box/package.nix
index d1dda3c87e75..2cd858c452c9 100644
--- a/pkgs/by-name/se/server-box/package.nix
+++ b/pkgs/by-name/se/server-box/package.nix
@@ -8,7 +8,8 @@
   runCommand,
   yq-go,
   _experimental-update-script-combinators,
-  gitUpdater,
+  nix-update-script,
+  dart,
 }:
 
 let
@@ -27,7 +28,7 @@ flutter335.buildFlutterApplication {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  gitHashes = lib.importJSON ./gitHashes.json;
+  gitHashes = lib.importJSON ./git-hashes.json;
 
   nativeBuildInputs = [
     copyDesktopItems
@@ -69,11 +70,22 @@ flutter335.buildFlutterApplication {
           yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
         '';
     updateScript = _experimental-update-script-combinators.sequence [
-      (gitUpdater { rev-prefix = "v"; })
-      (_experimental-update-script-combinators.copyAttrOutputToFile "server-box.pubspecSource" ./pubspec.lock.json)
+      (nix-update-script { })
+      (
+        (_experimental-update-script-combinators.copyAttrOutputToFile "server-box.pubspecSource" ./pubspec.lock.json)
+        // {
+          supportedFeatures = [ ];
+        }
+      )
       {
-        command = [ ./update-gitHashes.py ];
-        supportedFeatures = [ "silent" ];
+        command = [
+          dart.fetchGitHashesScript
+          "--input"
+          ./pubspec.lock.json
+          "--output"
+          ./git-hashes.json
+        ];
+        supportedFeatures = [ ];
       }
     ];
   };
diff --git a/pkgs/by-name/se/server-box/update-gitHashes.py b/pkgs/by-name/se/server-box/update-gitHashes.py
deleted file mode 100755
index ffa6feb66653..000000000000
--- a/pkgs/by-name/se/server-box/update-gitHashes.py
+++ /dev/null
@@ -1,51 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 nix-prefetch-git
-
-import json
-import subprocess
-import sys
-from pathlib import Path
-
-THIS_FOLDER = Path(__file__).parent.resolve()
-PUBSPEC_LOCK = THIS_FOLDER / "pubspec.lock.json"
-GIT_HASHES = THIS_FOLDER / "gitHashes.json"
-
-
-def fetch_git_hash(url: str, rev: str) -> str:
-    result = subprocess.run(
-        ["nix-prefetch-git", "--url", url, "--rev", rev],
-        capture_output=True,
-        text=True,
-        check=True,
-    )
-    return json.loads(result.stdout)["hash"]
-
-
-def main() -> None:
-    if not PUBSPEC_LOCK.exists():
-        sys.exit(1)
-    try:
-        data = json.loads(PUBSPEC_LOCK.read_text())
-    except json.JSONDecodeError:
-        sys.exit(1)
-    output: dict[str, str] = {}
-    for name, info in data.get("packages", {}).items():
-        if info.get("source") != "git":
-            continue
-        desc = info.get("description")
-        if not isinstance(desc, dict):
-            continue
-        url = desc.get("url")
-        rev = desc.get("resolved-ref")
-        if not (isinstance(url, str) and isinstance(rev, str)):
-            continue
-        try:
-            package_hash = fetch_git_hash(url, rev)
-        except subprocess.CalledProcessError:
-            continue
-        output[name] = package_hash
-    GIT_HASHES.write_text(json.dumps(output, indent=2) + "\n")
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/si/sideswap/git-hashes.json b/pkgs/by-name/si/sideswap/git-hashes.json
new file mode 100644
index 000000000000..7b83a0474f07
--- /dev/null
+++ b/pkgs/by-name/si/sideswap/git-hashes.json
@@ -0,0 +1,7 @@
+{
+  "permission_handler": "sha256-b2igh231BkLe/vkCACVyWg8SxR5V6wjmhPljEs9Ue3o=",
+  "permission_handler_windows": "sha256-b2igh231BkLe/vkCACVyWg8SxR5V6wjmhPljEs9Ue3o=",
+  "sideswap_logger": "sha256-cTJfSODRmIJXctLQ++BfvJ6OKflau94AjQdXg7j95B0=",
+  "sideswap_websocket": "sha256-vsG5eUFu/WJvY3y6jaWD/5GfULwpqh3bO4EZmmBSkbs=",
+  "window_size": "sha256-+lqY46ZURT0qcqPvHFXUnd83Uvfq79Xr+rw1AHqrpak="
+}
diff --git a/pkgs/by-name/si/sideswap/gitHashes.json b/pkgs/by-name/si/sideswap/gitHashes.json
deleted file mode 100644
index 7b83a0474f07..000000000000
--- a/pkgs/by-name/si/sideswap/gitHashes.json
+++ /dev/null
@@ -1,7 +0,0 @@
-{
-  "permission_handler": "sha256-b2igh231BkLe/vkCACVyWg8SxR5V6wjmhPljEs9Ue3o=",
-  "permission_handler_windows": "sha256-b2igh231BkLe/vkCACVyWg8SxR5V6wjmhPljEs9Ue3o=",
-  "sideswap_logger": "sha256-cTJfSODRmIJXctLQ++BfvJ6OKflau94AjQdXg7j95B0=",
-  "sideswap_websocket": "sha256-vsG5eUFu/WJvY3y6jaWD/5GfULwpqh3bO4EZmmBSkbs=",
-  "window_size": "sha256-+lqY46ZURT0qcqPvHFXUnd83Uvfq79Xr+rw1AHqrpak="
-}
diff --git a/pkgs/by-name/si/sideswap/package.nix b/pkgs/by-name/si/sideswap/package.nix
index 15967949091c..9f50ad310bfa 100644
--- a/pkgs/by-name/si/sideswap/package.nix
+++ b/pkgs/by-name/si/sideswap/package.nix
@@ -12,6 +12,7 @@
   runCommand,
   sideswap,
   yq,
+  dart,
 }:
 
 let
@@ -31,7 +32,7 @@ flutter332.buildFlutterApplication rec {
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
-  gitHashes = lib.importJSON ./gitHashes.json;
+  gitHashes = lib.importJSON ./git-hashes.json;
 
   # Provide OpenGL and libsideswap_client.so for the Flutter application.
   extraWrapProgramArgs = ''
@@ -87,19 +88,35 @@ flutter332.buildFlutterApplication rec {
     # Usage: nix-shell maintainers/scripts/update.nix --argstr package sideswap
     updateScript = _experimental-update-script-combinators.sequence [
       # Update sideswap to new release.
-      (gitUpdater { rev-prefix = "v"; })
+      (
+        (gitUpdater { rev-prefix = "v"; })
+        // {
+          supportedFeatures = [ ];
+        }
+      )
 
       # Update pubspec.lock.json file and related gitHashes attribute.
-      (_experimental-update-script-combinators.copyAttrOutputToFile "sideswap.pubspecSource" ./pubspec.lock.json)
+      (
+        (_experimental-update-script-combinators.copyAttrOutputToFile "sideswap.pubspecSource" ./pubspec.lock.json)
+        // {
+          supportedFeatures = [ ];
+        }
+      )
       {
-        command = [ ./update-gitHashes.py ];
-        supportedFeatures = [ "silent" ];
+        command = [
+          dart.fetchGitHashesScript
+          "--input"
+          ./pubspec.lock.json
+          "--output"
+          ./git-hashes.json
+        ];
+        supportedFeatures = [ ];
       }
 
       # Update libsideswap-client sub-package.
       {
         command = [ ./update-libsideswap-client.sh ];
-        supportedFeatures = [ "silent" ];
+        supportedFeatures = [ ];
       }
     ];
   };
diff --git a/pkgs/by-name/si/sideswap/update-gitHashes.py b/pkgs/by-name/si/sideswap/update-gitHashes.py
deleted file mode 100755
index ffa6feb66653..000000000000
--- a/pkgs/by-name/si/sideswap/update-gitHashes.py
+++ /dev/null
@@ -1,51 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 nix-prefetch-git
-
-import json
-import subprocess
-import sys
-from pathlib import Path
-
-THIS_FOLDER = Path(__file__).parent.resolve()
-PUBSPEC_LOCK = THIS_FOLDER / "pubspec.lock.json"
-GIT_HASHES = THIS_FOLDER / "gitHashes.json"
-
-
-def fetch_git_hash(url: str, rev: str) -> str:
-    result = subprocess.run(
-        ["nix-prefetch-git", "--url", url, "--rev", rev],
-        capture_output=True,
-        text=True,
-        check=True,
-    )
-    return json.loads(result.stdout)["hash"]
-
-
-def main() -> None:
-    if not PUBSPEC_LOCK.exists():
-        sys.exit(1)
-    try:
-        data = json.loads(PUBSPEC_LOCK.read_text())
-    except json.JSONDecodeError:
-        sys.exit(1)
-    output: dict[str, str] = {}
-    for name, info in data.get("packages", {}).items():
-        if info.get("source") != "git":
-            continue
-        desc = info.get("description")
-        if not isinstance(desc, dict):
-            continue
-        url = desc.get("url")
-        rev = desc.get("resolved-ref")
-        if not (isinstance(url, str) and isinstance(rev, str)):
-            continue
-        try:
-            package_hash = fetch_git_hash(url, rev)
-        except subprocess.CalledProcessError:
-            continue
-        output[name] = package_hash
-    GIT_HASHES.write_text(json.dumps(output, indent=2) + "\n")
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/ve/venera/git-hashes.json b/pkgs/by-name/ve/venera/git-hashes.json
new file mode 100644
index 000000000000..9123f1968eb0
--- /dev/null
+++ b/pkgs/by-name/ve/venera/git-hashes.json
@@ -0,0 +1,18 @@
+{
+  "desktop_webview_window": "sha256-c2f1CjfZJ8M9SJz65WQVG+0uuKaFMjQFFAGSNH9osjg=",
+  "flutter_7zip": "sha256-KHDq4XG3l+dq1NPW84wOK5kKbXJ8qCK8voGeTnX/Krw=",
+  "flutter_inappwebview": "sha256-9ocNFgXXqP28VmuJVXc81MUSPjIkzngOyEInMSxgwCU=",
+  "flutter_inappwebview_android": "sha256-9ocNFgXXqP28VmuJVXc81MUSPjIkzngOyEInMSxgwCU=",
+  "flutter_inappwebview_ios": "sha256-9ocNFgXXqP28VmuJVXc81MUSPjIkzngOyEInMSxgwCU=",
+  "flutter_inappwebview_macos": "sha256-9ocNFgXXqP28VmuJVXc81MUSPjIkzngOyEInMSxgwCU=",
+  "flutter_inappwebview_platform_interface": "sha256-9ocNFgXXqP28VmuJVXc81MUSPjIkzngOyEInMSxgwCU=",
+  "flutter_inappwebview_web": "sha256-9ocNFgXXqP28VmuJVXc81MUSPjIkzngOyEInMSxgwCU=",
+  "flutter_inappwebview_windows": "sha256-9ocNFgXXqP28VmuJVXc81MUSPjIkzngOyEInMSxgwCU=",
+  "flutter_qjs": "sha256-Mp9swQ4JEIyIEBQGlR7i+37Jp2sFGwL0uGrSTwE/n88=",
+  "flutter_saf": "sha256-zmRZ82aJPYX/N/lOUcOoT8UAHEDoUk0FTFSqB4gKR+U=",
+  "lodepng_flutter": "sha256-fOOhjoo3dzNNZI04Ie7GHLTfVlD5X+5IONpg8+RlmsE=",
+  "photo_view": "sha256-zRc/WCbVybWkF52KDZZXgvKA8bbXASI7Yj2RFzLhXUk=",
+  "rhttp": "sha256-6AH7A+CJg60Vk0ph3cJwj29GkmJEezI/VuZvRqqmOYs=",
+  "scrollable_positioned_list": "sha256-6XmBlNxE7DEqY2LsEFtVrshn2Xt55XnmaiTq+tiPInA=",
+  "webdav_client": "sha256-euNF7HdDtZ68BqSEq9BvO10BK09MxX2wWGoElFS0yeE="
+}
diff --git a/pkgs/by-name/ve/venera/gitHashes.json b/pkgs/by-name/ve/venera/gitHashes.json
deleted file mode 100644
index 9123f1968eb0..000000000000
--- a/pkgs/by-name/ve/venera/gitHashes.json
+++ /dev/null
@@ -1,18 +0,0 @@
-{
-  "desktop_webview_window": "sha256-c2f1CjfZJ8M9SJz65WQVG+0uuKaFMjQFFAGSNH9osjg=",
-  "flutter_7zip": "sha256-KHDq4XG3l+dq1NPW84wOK5kKbXJ8qCK8voGeTnX/Krw=",
-  "flutter_inappwebview": "sha256-9ocNFgXXqP28VmuJVXc81MUSPjIkzngOyEInMSxgwCU=",
-  "flutter_inappwebview_android": "sha256-9ocNFgXXqP28VmuJVXc81MUSPjIkzngOyEInMSxgwCU=",
-  "flutter_inappwebview_ios": "sha256-9ocNFgXXqP28VmuJVXc81MUSPjIkzngOyEInMSxgwCU=",
-  "flutter_inappwebview_macos": "sha256-9ocNFgXXqP28VmuJVXc81MUSPjIkzngOyEInMSxgwCU=",
-  "flutter_inappwebview_platform_interface": "sha256-9ocNFgXXqP28VmuJVXc81MUSPjIkzngOyEInMSxgwCU=",
-  "flutter_inappwebview_web": "sha256-9ocNFgXXqP28VmuJVXc81MUSPjIkzngOyEInMSxgwCU=",
-  "flutter_inappwebview_windows": "sha256-9ocNFgXXqP28VmuJVXc81MUSPjIkzngOyEInMSxgwCU=",
-  "flutter_qjs": "sha256-Mp9swQ4JEIyIEBQGlR7i+37Jp2sFGwL0uGrSTwE/n88=",
-  "flutter_saf": "sha256-zmRZ82aJPYX/N/lOUcOoT8UAHEDoUk0FTFSqB4gKR+U=",
-  "lodepng_flutter": "sha256-fOOhjoo3dzNNZI04Ie7GHLTfVlD5X+5IONpg8+RlmsE=",
-  "photo_view": "sha256-zRc/WCbVybWkF52KDZZXgvKA8bbXASI7Yj2RFzLhXUk=",
-  "rhttp": "sha256-6AH7A+CJg60Vk0ph3cJwj29GkmJEezI/VuZvRqqmOYs=",
-  "scrollable_positioned_list": "sha256-6XmBlNxE7DEqY2LsEFtVrshn2Xt55XnmaiTq+tiPInA=",
-  "webdav_client": "sha256-euNF7HdDtZ68BqSEq9BvO10BK09MxX2wWGoElFS0yeE="
-}
diff --git a/pkgs/by-name/ve/venera/package.nix b/pkgs/by-name/ve/venera/package.nix
index 99de216280d7..4c95134f34f3 100644
--- a/pkgs/by-name/ve/venera/package.nix
+++ b/pkgs/by-name/ve/venera/package.nix
@@ -8,7 +8,8 @@
   runCommand,
   yq-go,
   _experimental-update-script-combinators,
-  gitUpdater,
+  nix-update-script,
+  dart,
 }:
 
 let
@@ -27,7 +28,7 @@ flutter335.buildFlutterApplication {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  gitHashes = lib.importJSON ./gitHashes.json;
+  gitHashes = lib.importJSON ./git-hashes.json;
 
   nativeBuildInputs = [ copyDesktopItems ];
 
@@ -70,11 +71,22 @@ flutter335.buildFlutterApplication {
           yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
         '';
     updateScript = _experimental-update-script-combinators.sequence [
-      (gitUpdater { rev-prefix = "v"; })
-      (_experimental-update-script-combinators.copyAttrOutputToFile "venera.pubspecSource" ./pubspec.lock.json)
+      (nix-update-script { })
+      (
+        (_experimental-update-script-combinators.copyAttrOutputToFile "venera.pubspecSource" ./pubspec.lock.json)
+        // {
+          supportedFeatures = [ ];
+        }
+      )
       {
-        command = [ ./update-gitHashes.py ];
-        supportedFeatures = [ "silent" ];
+        command = [
+          dart.fetchGitHashesScript
+          "--input"
+          ./pubspec.lock.json
+          "--output"
+          ./git-hashes.json
+        ];
+        supportedFeatures = [ ];
       }
     ];
   };
diff --git a/pkgs/by-name/ve/venera/update-gitHashes.py b/pkgs/by-name/ve/venera/update-gitHashes.py
deleted file mode 100755
index ffa6feb66653..000000000000
--- a/pkgs/by-name/ve/venera/update-gitHashes.py
+++ /dev/null
@@ -1,51 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 nix-prefetch-git
-
-import json
-import subprocess
-import sys
-from pathlib import Path
-
-THIS_FOLDER = Path(__file__).parent.resolve()
-PUBSPEC_LOCK = THIS_FOLDER / "pubspec.lock.json"
-GIT_HASHES = THIS_FOLDER / "gitHashes.json"
-
-
-def fetch_git_hash(url: str, rev: str) -> str:
-    result = subprocess.run(
-        ["nix-prefetch-git", "--url", url, "--rev", rev],
-        capture_output=True,
-        text=True,
-        check=True,
-    )
-    return json.loads(result.stdout)["hash"]
-
-
-def main() -> None:
-    if not PUBSPEC_LOCK.exists():
-        sys.exit(1)
-    try:
-        data = json.loads(PUBSPEC_LOCK.read_text())
-    except json.JSONDecodeError:
-        sys.exit(1)
-    output: dict[str, str] = {}
-    for name, info in data.get("packages", {}).items():
-        if info.get("source") != "git":
-            continue
-        desc = info.get("description")
-        if not isinstance(desc, dict):
-            continue
-        url = desc.get("url")
-        rev = desc.get("resolved-ref")
-        if not (isinstance(url, str) and isinstance(rev, str)):
-            continue
-        try:
-            package_hash = fetch_git_hash(url, rev)
-        except subprocess.CalledProcessError:
-            continue
-        output[name] = package_hash
-    GIT_HASHES.write_text(json.dumps(output, indent=2) + "\n")
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/wi/windsend/git-hashes.json b/pkgs/by-name/wi/windsend/git-hashes.json
new file mode 100644
index 000000000000..aaf02669f3f5
--- /dev/null
+++ b/pkgs/by-name/wi/windsend/git-hashes.json
@@ -0,0 +1,4 @@
+{
+  "media_scanner": "sha256-vlHsSmw0/bVDSwB/jwdj/flfcizDjYKHOItOb/jWQGM=",
+  "open_filex": "sha256-dKLOmk+C9Rzw0wq18I5hkR2T4VcdmT4coimmgF+GzV8="
+}
diff --git a/pkgs/by-name/wi/windsend/gitHashes.json b/pkgs/by-name/wi/windsend/gitHashes.json
deleted file mode 100644
index aaf02669f3f5..000000000000
--- a/pkgs/by-name/wi/windsend/gitHashes.json
+++ /dev/null
@@ -1,4 +0,0 @@
-{
-  "media_scanner": "sha256-vlHsSmw0/bVDSwB/jwdj/flfcizDjYKHOItOb/jWQGM=",
-  "open_filex": "sha256-dKLOmk+C9Rzw0wq18I5hkR2T4VcdmT4coimmgF+GzV8="
-}
diff --git a/pkgs/by-name/wi/windsend/package.nix b/pkgs/by-name/wi/windsend/package.nix
index f2edd579f4e9..5b3c6d8d39f9 100644
--- a/pkgs/by-name/wi/windsend/package.nix
+++ b/pkgs/by-name/wi/windsend/package.nix
@@ -19,7 +19,7 @@ flutter332.buildFlutterApplication rec {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  gitHashes = lib.importJSON ./gitHashes.json;
+  gitHashes = lib.importJSON ./git-hashes.json;
 
   sourceRoot = "${src.name}/flutter/wind_send";
 
diff --git a/pkgs/by-name/wi/windsend/update-gitHashes.py b/pkgs/by-name/wi/windsend/update-gitHashes.py
deleted file mode 100755
index ffa6feb66653..000000000000
--- a/pkgs/by-name/wi/windsend/update-gitHashes.py
+++ /dev/null
@@ -1,51 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 nix-prefetch-git
-
-import json
-import subprocess
-import sys
-from pathlib import Path
-
-THIS_FOLDER = Path(__file__).parent.resolve()
-PUBSPEC_LOCK = THIS_FOLDER / "pubspec.lock.json"
-GIT_HASHES = THIS_FOLDER / "gitHashes.json"
-
-
-def fetch_git_hash(url: str, rev: str) -> str:
-    result = subprocess.run(
-        ["nix-prefetch-git", "--url", url, "--rev", rev],
-        capture_output=True,
-        text=True,
-        check=True,
-    )
-    return json.loads(result.stdout)["hash"]
-
-
-def main() -> None:
-    if not PUBSPEC_LOCK.exists():
-        sys.exit(1)
-    try:
-        data = json.loads(PUBSPEC_LOCK.read_text())
-    except json.JSONDecodeError:
-        sys.exit(1)
-    output: dict[str, str] = {}
-    for name, info in data.get("packages", {}).items():
-        if info.get("source") != "git":
-            continue
-        desc = info.get("description")
-        if not isinstance(desc, dict):
-            continue
-        url = desc.get("url")
-        rev = desc.get("resolved-ref")
-        if not (isinstance(url, str) and isinstance(rev, str)):
-            continue
-        try:
-            package_hash = fetch_git_hash(url, rev)
-        except subprocess.CalledProcessError:
-            continue
-        output[name] = package_hash
-    GIT_HASHES.write_text(json.dumps(output, indent=2) + "\n")
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/wi/windsend/update.sh b/pkgs/by-name/wi/windsend/update.sh
index af50ff8a4108..9a6a7ad53862 100755
--- a/pkgs/by-name/wi/windsend/update.sh
+++ b/pkgs/by-name/wi/windsend/update.sh
@@ -29,4 +29,4 @@ flutter pub get
 yq . pubspec.lock >"$PACKAGE_DIR/pubspec.lock.json"
 popd
 rm -rf "$source"
-./update-gitHashes.py
+$(nix eval --file . dart.fetchGitHashesScript) --input $PACKAGE_DIR/pubspec.lock.json --output $PACKAGE_DIR/git-hashes.json
diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
index 217bbeab0c46..5f711e071486 100644
--- a/pkgs/development/compilers/dart/default.nix
+++ b/pkgs/development/compilers/dart/default.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgramArg = "--version";
 
   passthru = {
+    fetchGitHashesScript = ./fetch-git-hashes.py;
     updateScript = ./update.sh;
     tests = {
       testCreate = runCommand "dart-test-create" { nativeBuildInputs = [ finalAttrs.finalPackage ]; } ''
diff --git a/pkgs/development/compilers/dart/fetch-git-hashes.py b/pkgs/development/compilers/dart/fetch-git-hashes.py
new file mode 100755
index 000000000000..b2b3f67746db
--- /dev/null
+++ b/pkgs/development/compilers/dart/fetch-git-hashes.py
@@ -0,0 +1,51 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 --packages python3 nix-prefetch-git
+
+import argparse
+import json
+import subprocess
+from pathlib import Path
+
+
+def fetch_git_hash(url: str, rev: str) -> str:
+    result = subprocess.run(
+        ["nix-prefetch-git", "--url", url, "--rev", rev],
+        capture_output=True,
+        text=True,
+        check=True,
+    )
+    return json.loads(result.stdout)["hash"]
+
+
+def main() -> None:
+    parser = argparse.ArgumentParser()
+    parser.add_argument(
+        "-i",
+        "--input",
+        type=Path,
+        default=Path(__file__).parent.resolve() / "pubspec.lock.json",
+    )
+    parser.add_argument("-o", "--output", type=Path, default=None)
+    args = parser.parse_args()
+    output_file: Path | None = args.output
+    output: dict[str, str] = {}
+    for name, info in json.loads(args.input.read_text()).get("packages", {}).items():
+        if info.get("source") != "git":
+            continue
+        desc = info.get("description")
+        if not isinstance(desc, dict):
+            continue
+        url = desc.get("url")
+        rev = desc.get("resolved-ref")
+        if not (isinstance(url, str) and isinstance(rev, str)):
+            continue
+        output[name] = fetch_git_hash(url, rev)
+    output_json = json.dumps(output, indent=2, sort_keys=True) + "\n"
+    if output_file:
+        output_file.write_text(output_json)
+    else:
+        print(output_json, end="")
+
+
+if __name__ == "__main__":
+    main()
