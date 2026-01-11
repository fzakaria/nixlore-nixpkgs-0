From: "Peter Kling" <1018801+pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apprise: add support for macOS desktop notifications
Date: Sun, 11 Jan 2026 09:09:19 +0000
Message-ID: <478962.patch.a6fc888770f5@nixpkgs.nixlore.dev>
In-Reply-To: <478962@nixpkgs.nixlore.dev>
References: <478962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478962/commits/a6fc888770f55cf19b63c3392866f5beaef21318
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apprise supports desktop notifications on macOS (e.g., via `apprise -b "Hello World" "macosx://"`). This feature uses terminal-notifier under the hood. Unfortunately, the potential paths to terminal-notifier are hardcoded into apprise. Thus, nixpkgs's apprise does currently not support desktop notifications on macOS.

This PR adds the terminal-notifier dependency under macOS and patches the hardcoded paths to use nixpkgs's terminal-notifier.

(cherry picked from commit 3e991220051d642453df3a64ee5d7aa805187491)
---
 pkgs/development/python-modules/apprise/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/apprise/default.nix b/pkgs/development/python-modules/apprise/default.nix
index 3f7d2cf211f0..f4110049ee5f 100644
--- a/pkgs/development/python-modules/apprise/default.nix
+++ b/pkgs/development/python-modules/apprise/default.nix
@@ -17,6 +17,8 @@
   requests,
   requests-oauthlib,
   setuptools,
+  stdenv,
+  terminal-notifier,
   testers,
 }:
 
@@ -32,6 +34,11 @@ buildPythonPackage rec {
     hash = "sha256-jzvjGLtCnCAXRw4zkoouMTy/dgD8dLgYR4KjcGDbNmo=";
   };
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace apprise/plugins/macosx.py \
+    --replace-fail "/opt/homebrew/bin/terminal-notifier" "${lib.getExe' terminal-notifier "terminal-notifier"}"
+  '';
+
   nativeBuildInputs = [ installShellFiles ];
 
   build-system = [
