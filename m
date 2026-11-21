From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.i3ipc: raise test timeout on darwin
Date: Sat, 21 Nov 2026 05:04:46 +0000
Message-ID: <591159.patch.303e41ddf572@nixpkgs.nixlore.dev>
In-Reply-To: <591159@nixpkgs.nixlore.dev>
References: <591159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591159/commits/303e41ddf57232322915c958c419e925ffa8c0c0
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/i3ipc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
index cde46e5c7bce..902722664fe4 100644
--- a/pkgs/development/python-modules/i3ipc/default.nix
+++ b/pkgs/development/python-modules/i3ipc/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
@@ -65,6 +66,9 @@ buildPythonPackage rec {
     xvfb
   ];
 
+  # Starting Xvfb and i3 for each test can exceed the 5 s timeout from pytest.ini on Darwin
+  pytestFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "--timeout=30" ];
+
   disabledTestPaths = [
     # Timeout
     "test/test_shutdown_event.py::TestShutdownEvent::test_shutdown_event_reconnect"
