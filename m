From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gst-python: fix compilation when `doInstallCheck=false`
Date: Sun, 12 Oct 2025 08:08:36 +0000
Message-ID: <451261.patch.a67f93993ee1@nixpkgs.nixlore.dev>
In-Reply-To: <451261@nixpkgs.nixlore.dev>
References: <451261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451261/commits/a67f93993ee1ffb5b657ae7b26e0dcb047e9df1b
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cross compiling sets `doInstallCheck = false`, however without
`-Dtests=disabled` meson would still expect test dependencies
(gst-rtsp-server) to be present, and fail.
---
 pkgs/development/python-modules/gst-python/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index 12e20e097e81..91b01f87844e 100644
--- a/pkgs/development/python-modules/gst-python/default.nix
+++ b/pkgs/development/python-modules/gst-python/default.nix
@@ -82,6 +82,12 @@ buildPythonPackage rec {
     "-Dpython-exe=${python.pythonOnBuildForHost.interpreter}"
   ];
 
+  preConfigure = ''
+    if [ -z "$doInstallCheck" ]; then
+      mesonFlagsArray+=("-Dtests=disabled")
+    fi
+  '';
+
   # TODO: Meson setup hook does not like buildPythonPackage
   # https://github.com/NixOS/nixpkgs/issues/47390
   installCheckPhase = "meson test --print-errorlogs";
