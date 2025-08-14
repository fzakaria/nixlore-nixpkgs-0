From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python312.pkgs.nox: argument list reprdering
Date: Thu, 14 Aug 2025 22:33:33 +0000
Message-ID: <433810.patch.27fde96e92bc@nixpkgs.nixlore.dev>
In-Reply-To: <433810@nixpkgs.nixlore.dev>
References: <433810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433810/commits/27fde96e92bc457db191437ad7ff62f00eaa6499
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nox/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nox/default.nix b/pkgs/development/python-modules/nox/default.nix
index 9b223ee4e523..b12a6952df26 100644
--- a/pkgs/development/python-modules/nox/default.nix
+++ b/pkgs/development/python-modules/nox/default.nix
@@ -1,15 +1,23 @@
 {
   lib,
-  argcomplete,
   buildPythonPackage,
-  colorlog,
   fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
   hatchling,
+
+  # dependencies
+  argcomplete,
+  colorlog,
   jinja2,
   packaging,
-  pytestCheckHook,
-  pythonOlder,
   tomli,
+
+  # tests
+  pytestCheckHook,
+
+  # passthru
   tox,
   uv,
   virtualenv,
