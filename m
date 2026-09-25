From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.buildstream-plugins: add per-plugin optional-dependencies
Date: Fri, 25 Sep 2026 13:31:43 +0000
Message-ID: <566852.patch.1da6b7096062@nixpkgs.nixlore.dev>
In-Reply-To: <566852@nixpkgs.nixlore.dev>
References: <566852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566852/commits/1da6b7096062a2fb1d0691c4b8669941572efb9a
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose requests (docker source) and tomli (cargo source, Python < 3.11)
as optional-dependencies instead of forcing them on every consumer,
matching upstream's requirements/plugin-requirements.txt.

Assisted-by: Claude <noreply@anthropic.com>
---
 .../buildstream-plugins/default.nix               | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/buildstream-plugins/default.nix b/pkgs/development/python-modules/buildstream-plugins/default.nix
index b4255def998a..cf07c627aa7a 100644
--- a/pkgs/development/python-modules/buildstream-plugins/default.nix
+++ b/pkgs/development/python-modules/buildstream-plugins/default.nix
@@ -5,8 +5,10 @@
   gitUpdater,
   setuptools,
   cython,
+  pythonOlder,
+  requests,
+  tomli,
 }:
-
 buildPythonPackage (finalAttrs: {
   pname = "buildstream-plugins";
   version = "2.8.0";
@@ -24,6 +26,17 @@ buildPythonPackage (finalAttrs: {
     setuptools
   ];
 
+  # Per-plugin extras, matching requirements/plugin-requirements.txt upstream:
+  # these are only needed by users of the corresponding source/element, not by
+  # buildstream-plugins itself, so they're kept optional rather than forced on
+  # everyone via `dependencies`.
+  optional-dependencies = {
+    # Cargo source: only needed on Python < 3.11, which lacks stdlib tomllib.
+    cargo = lib.optionals (pythonOlder "3.11") [ tomli ];
+    # Docker source.
+    docker = [ requests ];
+  };
+
   # Do not run pyTest, causes infinite recursion as `buildstream-plugins`
   # depends on `Buildstream`, and vice-versa for tests.
   # May be fixable by skipping certain tests? TODO.
