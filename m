From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnut: support WASI
Date: Mon, 26 Oct 2026 08:45:36 +0000
Message-ID: <579139.patch.88e8955f644a@nixpkgs.nixlore.dev>
In-Reply-To: <579139@nixpkgs.nixlore.dev>
References: <579139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579139/commits/88e8955f644a13b924bfa3bbd1b425af50fe07a1
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Makefile runs the new `pnut-sh` to make `pnut-sh.sh`. When the build platform cannot run it, use the `pnut` of the build platform. The output is the same, because `pnut-sh.sh` does not depend on the host platform.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 pkgs/by-name/pn/pnut/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pn/pnut/package.nix b/pkgs/by-name/pn/pnut/package.nix
index fa8cb8897eea..386cbc57055b 100644
--- a/pkgs/by-name/pn/pnut/package.nix
+++ b/pkgs/by-name/pn/pnut/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  buildPackages,
   fetchFromGitHub,
   gcc,
 }:
@@ -19,6 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-q0JoW8Tw25m+Hp9W/LxzC3yt78J1AmeV1G3h41RHIOI=";
   };
 
+  # The Makefile runs the new `pnut-sh` to make `pnut-sh.sh`.
+  # When the build platform cannot run it, use the `pnut` of the build platform.
+  ${if stdenv.buildPlatform.canExecute stdenv.hostPlatform then null else "postPatch"} = ''
+    substituteInPlace Makefile \
+      --replace-fail './$(BUILD_DIR)/pnut-sh $(BUILD_OPT_SH)' '${lib.getExe buildPackages.pnut} $(BUILD_OPT_SH)'
+  '';
+
   preInstall = "mkdir -p $out/bin";
 
   installFlags = [
@@ -48,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = [
       "aarch64-darwin"
       "x86_64-linux"
-    ];
+    ]
+    ++ lib.platforms.wasi;
   };
 })
