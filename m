From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamlink: disable broken tests on darwin
Date: Fri, 24 Apr 2026 10:34:51 +0000
Message-ID: <513047.patch.7752dbb82c6a@nixpkgs.nixlore.dev>
In-Reply-To: <513047@nixpkgs.nixlore.dev>
References: <513047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513047/commits/7752dbb82c6a664b455afc3549bbd07712c9017a
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disables tests that rely on the SO_BINDTODEVICE socket option, which is not available on macOS.
---
 pkgs/by-name/st/streamlink/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/st/streamlink/package.nix b/pkgs/by-name/st/streamlink/package.nix
index 55ade72d5ae1..4197ac4cf413 100644
--- a/pkgs/by-name/st/streamlink/package.nix
+++ b/pkgs/by-name/st/streamlink/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3Packages,
   fetchPypi,
   replaceVars,
@@ -41,6 +42,13 @@ python3Packages.buildPythonApplication rec {
   disabledTests = [
     # requires ffmpeg to be in PATH
     "test_no_cache"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # requires Linux-only socket.SO_BINDTODEVICE
+    "test_set_interface[unix-iface]"
+    "test_set_interface[unix-iface-prefix]"
+    "test_set_interface[unix-ifhost-prefix]"
+    "test_set_interface[unix-ifhost-prefix-invalid]"
   ];
 
   propagatedBuildInputs =
