From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 82/84] jogl: fix darwin build
Date: Mon, 19 Oct 2026 11:50:50 +0000
Message-ID: <575970.patch.42011cb900ae@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/42011cb900ae627c15b5e14fb8e533d2af05fc1a
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The native gluegen build failed on darwin because the ant build files
hardcode `-mmacosx-version-min=10.7`, while `clock_gettime`,
`CLOCK_MONOTONIC` and `CLOCK_REALTIME` are only available since macOS
10.12 and the build compiles with `-Werror,-Wunguarded-availability`.
Raise the deployment target to 10.12.

Additionally, gluegen's default ant target runs `dump.localinfo`, which
executes a junit test case grabbing a singleton lock by binding
127.0.0.1:59999. Binding is denied in the Nix sandbox on darwin, and the
lock is then retried for 15 minutes, hanging the build. The lock only
serves to serialize concurrently running test JVMs, which does not
happen here, so disable it.

Assisted-by: opencode (GLM-5.3-Flash)
---
 pkgs/by-name/jo/jogl/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/jo/jogl/package.nix b/pkgs/by-name/jo/jogl/package.nix
index c3cd5adcfa69..88e39f33af96 100644
--- a/pkgs/by-name/jo/jogl/package.nix
+++ b/pkgs/by-name/jo/jogl/package.nix
@@ -72,6 +72,22 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     sed -i '/if="use.macos/d' gluegen/make/gluegen-cpptasks-base.xml
     rm -r jogl/oculusvr-sdk
+  ''
+  # clock_gettime and CLOCK_MONOTONIC/CLOCK_REALTIME are only available since
+  # macOS 10.12, while the build files hardcode a 10.7 deployment target.
+  # With -Werror,-Wunguarded-availability the native build then fails.
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace gluegen/make/gluegen-cpptasks-base.xml \
+      --replace-fail '-mmacosx-version-min=10.7' '-mmacosx-version-min=10.12'
+  ''
+  # gluegen's default ant target runs 'dump.localinfo', which executes a junit
+  # test case extending SingletonJunitCase. That class grabs a singleton lock by
+  # binding 127.0.0.1:59999, which is blocked in the sandbox, and then retries
+  # for 15 minutes, hanging the build. The lock only serves to serialize
+  # concurrently running test JVMs, which never happens here; disable it.
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace gluegen/src/junit/com/jogamp/junit/util/SingletonJunitCase.java \
+      --replace-fail 'private static boolean enabled = true;' 'private static boolean enabled = false;'
   '';
 
   nativeBuildInputs = [
