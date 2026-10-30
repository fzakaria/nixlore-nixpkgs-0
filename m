From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ha-mqtt-discoverable: 0.25.2 -> 0.26.1
Date: Fri, 30 Oct 2026 09:04:57 +0000
Message-ID: <580876.patch.e49dcb4f7a9d@nixpkgs.nixlore.dev>
In-Reply-To: <580876@nixpkgs.nixlore.dev>
References: <580876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580876/commits/e49dcb4f7a9d5671d578e0d6e582bc92cf04471a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/unixorn/ha-mqtt-discoverable/releases/tag/v0.26.1
---
 .../python-modules/ha-mqtt-discoverable/default.nix      | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix b/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix
index d797b3acdb2f..e859c858b1f3 100644
--- a/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix
+++ b/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ha-mqtt-discoverable";
-  version = "0.25.2";
+  version = "0.26.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "unixorn";
     repo = "ha-mqtt-discoverable";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7MZDzaGJExEBjNjqjIyYWrnoGbt/dVbWlNkU33jvvU0=";
+    hash = "sha256-mR52KsMiNk6dGoROJAQk7DgrIcKdMhpWGNVOFM48Kiw=";
   };
 
   pythonRelaxDeps = [
@@ -27,6 +27,11 @@ buildPythonPackage (finalAttrs: {
     "pydantic"
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "poetry-core>=2.5.0" "poetry-core"
+  '';
+
   build-system = [ poetry-core ];
 
   dependencies = [
