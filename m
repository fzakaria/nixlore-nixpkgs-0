From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ruamel: fix max_depth not set
Date: Fri, 20 Mar 2026 12:48:53 +0000
Message-ID: <501624.patch.e8589f4cc45d@nixpkgs.nixlore.dev>
In-Reply-To: <501624@nixpkgs.nixlore.dev>
References: <501624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501624/commits/e8589f4cc45dd8c04f5f5a7225a728bb49d114be
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ruamel-yaml/default.nix    |  2 ++
 .../ruamel-yaml/loader-max-depth.patch        | 35 +++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/ruamel-yaml/loader-max-depth.patch

diff --git a/pkgs/development/python-modules/ruamel-yaml/default.nix b/pkgs/development/python-modules/ruamel-yaml/default.nix
index 3d811e098d7b..12115a1e145a 100644
--- a/pkgs/development/python-modules/ruamel-yaml/default.nix
+++ b/pkgs/development/python-modules/ruamel-yaml/default.nix
@@ -19,6 +19,8 @@ buildPythonPackage rec {
     hash = "sha256-U+tmzSeEnv+Wjr+PC/YfRs2sLaHR81dt1MzumyXDGZM=";
   };
 
+  patches = [ ./loader-max-depth.patch ];
+
   nativeBuildInputs = [ setuptools ];
 
   # Tests use relative paths
diff --git a/pkgs/development/python-modules/ruamel-yaml/loader-max-depth.patch b/pkgs/development/python-modules/ruamel-yaml/loader-max-depth.patch
new file mode 100644
index 000000000000..0019320fab5f
--- /dev/null
+++ b/pkgs/development/python-modules/ruamel-yaml/loader-max-depth.patch
@@ -0,0 +1,35 @@
+diff --git a/loader.py b/loader.py
+--- a/loader.py
++++ b/loader.py
+@@ -28,6 +28,7 @@ class BaseLoader(Reader, Scanner, Parser, Composer, BaseConstructor, VersionedRe
+         preserve_quotes: Optional[bool] = None,
+     ) -> None:
+         self.comment_handling = None
++        self.max_depth = 0
+         Reader.__init__(self, stream, loader=self)
+         Scanner.__init__(self, loader=self)
+         Parser.__init__(self, loader=self)
+@@ -43,6 +44,7 @@ class SafeLoader(Reader, Scanner, Parser, Composer, SafeConstructor, VersionedRe
+         preserve_quotes: Optional[bool] = None,
+     ) -> None:
+         self.comment_handling = None
++        self.max_depth = 0
+         Reader.__init__(self, stream, loader=self)
+         Scanner.__init__(self, loader=self)
+         Parser.__init__(self, loader=self)
+@@ -59,6 +61,7 @@ class Loader(Reader, Scanner, Parser, Composer, Constructor, VersionedResolver):
+         preserve_quotes: Optional[bool] = None,
+     ) -> None:
+         self.comment_handling = None
++        self.max_depth = 0
+         Reader.__init__(self, stream, loader=self)
+         Scanner.__init__(self, loader=self)
+         Parser.__init__(self, loader=self)
+@@ -82,6 +85,7 @@ class RoundTripLoader(
+     ) -> None:
+         # self.reader = Reader.__init__(self, stream)
+         self.comment_handling = None  # issue 385
++        self.max_depth = 0
+         Reader.__init__(self, stream, loader=self)
+         RoundTripScanner.__init__(self, loader=self)
+         RoundTripParser.__init__(self, loader=self)
