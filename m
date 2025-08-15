From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.busylight-for-humans: add optional dependencies of busyserve
Date: Fri, 15 Aug 2025 14:54:19 +0000
Message-ID: <433998.patch.53ff77e65465@nixpkgs.nixlore.dev>
In-Reply-To: <433998@nixpkgs.nixlore.dev>
References: <433998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433998/commits/53ff77e6546572980ebdee2c8d84b464ddb8befc
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:

    $ nix-shell --packages 'python3Packages.busylight-for-humans' --run 'busyserve'
    The package `uvicorn` is missing, unable to serve the busylight API.

After:

    $ nix-shell --packages 'python3Packages.busylight-for-humans.overridePythonAttrs (p: { dependencies = p.dependencies ++ p.optional-dependencies.webapi; })' --run 'busyserve'
    INFO:     Started server process [47202]
    INFO:     Waiting for application startup.
    INFO:     Application startup complete.
    INFO:     Uvicorn running on http://0.0.0.0:8000 (Press CTRL+C to quit)

Upstream: https://github.com/JnyJny/busylight/blob/v0.35.2/pyproject.toml#L26
---
 .../python-modules/busylight-for-humans/default.nix      | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/busylight-for-humans/default.nix b/pkgs/development/python-modules/busylight-for-humans/default.nix
index f60436f64846..ea27f5bcaef8 100644
--- a/pkgs/development/python-modules/busylight-for-humans/default.nix
+++ b/pkgs/development/python-modules/busylight-for-humans/default.nix
@@ -3,6 +3,7 @@
   bitvector-for-humans,
   buildPythonPackage,
   fetchFromGitHub,
+  fastapi,
   hidapi,
   loguru,
   poetry-core,
@@ -11,6 +12,7 @@
   pytestCheckHook,
   pythonOlder,
   typer,
+  uvicorn,
   webcolors,
   udevCheckHook,
 }:
@@ -40,6 +42,13 @@ buildPythonPackage rec {
     webcolors
   ];
 
+  optional-dependencies = {
+    webapi = [
+      fastapi
+      uvicorn
+    ];
+  };
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-mock
