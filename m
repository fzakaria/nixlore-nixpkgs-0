From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.choreographer: patch launcher with browser path
Date: Sat, 17 Oct 2026 20:33:59 +0000
Message-ID: <575385.patch.450b3121e66e@nixpkgs.nixlore.dev>
In-Reply-To: <575385@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385/commits/450b3121e66e318c33e7fb8f00ccb73ada9853b8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/choreographer/default.nix           |  5 +++++
 .../python-modules/choreographer/inject-browser.patch  | 10 ++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/python-modules/choreographer/inject-browser.patch

diff --git a/pkgs/development/python-modules/choreographer/default.nix b/pkgs/development/python-modules/choreographer/default.nix
index ab80bc91370b..32cdcfecaedb 100644
--- a/pkgs/development/python-modules/choreographer/default.nix
+++ b/pkgs/development/python-modules/choreographer/default.nix
@@ -24,6 +24,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-CGIH3tkRX9wheZeUXA+eW4yS8Lmee6W/R0pfJySpKHQ=";
   };
 
+  patches = [
+    # Inject browser path from nix
+    ./inject-browser.patch
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail ', "setuptools-git-versioning"' "" \
diff --git a/pkgs/development/python-modules/choreographer/inject-browser.patch b/pkgs/development/python-modules/choreographer/inject-browser.patch
new file mode 100644
index 000000000000..a645db9d7c98
--- /dev/null
+++ b/pkgs/development/python-modules/choreographer/inject-browser.patch
@@ -0,0 +1,10 @@
+diff --git a/src/choreographer/utils/_which.py b/src/choreographer/utils/_which.py
+index 269baa8..8e3e4ae 100644
+--- a/src/choreographer/utils/_which.py
++++ b/src/choreographer/utils/_which.py
+@@ -96,4 +96,4 @@ def get_browser_path(*args: Any, **kwargs: Any) -> str | None:  # noqa: D417, do
+         which accepts a ``skip_local`` argument.
+ 
+     """
+-    return os.environ.get("BROWSER_PATH", browser_which(*args, **kwargs))
++    return os.environ.get("BROWSER_PATH", "@NIX_BROWSER_PATH@")
