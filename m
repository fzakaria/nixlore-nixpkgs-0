From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] session-desktop: 1.18.0 -> 1.18.1
Date: Sat, 05 Sep 2026 17:25:25 +0000
Message-ID: <560263.patch.9febaad5bb5a@nixpkgs.nixlore.dev>
In-Reply-To: <560263@nixpkgs.nixlore.dev>
References: <560263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560263/commits/9febaad5bb5ad722db65440b2a8a472835a84428
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../add-pnpm-tarball-integrities.patch        | 44 +++++++++++++++++++
 .../se/session-desktop/generate_pnpm_patch.py | 37 ++++++++++++++++
 pkgs/by-name/se/session-desktop/package.nix   | 18 +++++---
 pkgs/by-name/se/session-desktop/update.sh     | 16 ++++++-
 4 files changed, 108 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/se/session-desktop/add-pnpm-tarball-integrities.patch
 create mode 100755 pkgs/by-name/se/session-desktop/generate_pnpm_patch.py

diff --git a/pkgs/by-name/se/session-desktop/add-pnpm-tarball-integrities.patch b/pkgs/by-name/se/session-desktop/add-pnpm-tarball-integrities.patch
new file mode 100644
index 000000000000..83bc69d02c61
--- /dev/null
+++ b/pkgs/by-name/se/session-desktop/add-pnpm-tarball-integrities.patch
@@ -0,0 +1,44 @@
+--- a/pnpm-lock.yaml
++++ b/pnpm-lock.yaml
+@@ -1160 +1160 @@
+-    resolution: {tarball: https://github.com/session-foundation/session-emoji-mart/releases/download/v5.6.0/emoji-mart-data-v1.2.1.tgz}
++    resolution: {integrity: sha512-JR40zY+VXUMdI9itDS8PGJK8ThRpxKb2eL4lHv/uUFVHdqt2GdBNj1mhKg1RiAqq4/MZDQYQyia8kxDX/TsdtA==, tarball: https://github.com/session-foundation/session-emoji-mart/releases/download/v5.6.0/emoji-mart-data-v1.2.1.tgz}
+@@ -1164 +1164 @@
+-    resolution: {tarball: https://github.com/session-foundation/session-emoji-mart/releases/download/v5.6.0/emoji-mart-react-v1.1.1.tgz}
++    resolution: {integrity: sha512-yysTeYN2fOaK9e9rgohm7UiDnVaX5DFooQziHKutRL/m44AILqqpbgwzNDsHt5Q+E7kF/tIO09O0OHWbAEWHkg==, tarball: https://github.com/session-foundation/session-emoji-mart/releases/download/v5.6.0/emoji-mart-react-v1.1.1.tgz}
+@@ -1223 +1223 @@
+-    resolution: {tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-darwin-arm64-0.34.5.tgz}
++    resolution: {integrity: sha512-0OrdgJ6O6iS3EJwhqIBKUCgFlXGj+IuTehPtkents2kfg7Bi6rOgxEH4E1tPBaPAvO1ot0np/DbJ5a8yTqxUEQ==, tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-darwin-arm64-0.34.5.tgz}
+@@ -1230 +1230 @@
+-    resolution: {tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-darwin-x64-0.34.5.tgz}
++    resolution: {integrity: sha512-lDdMW6VAz8/lCLRVsdbepsqqohxpJqXDYxU6xHU+amtI9eE16VTqdMdTBU3cc3PqTWF/rX1qhIIi5UbhB69i+w==, tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-darwin-x64-0.34.5.tgz}
+@@ -1237 +1237 @@
+-    resolution: {tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-darwin-arm64-1.2.4.tar.gz}
++    resolution: {integrity: sha512-29f2Pg9m4JrkDn6Zw7bM8egPFfFVg6csVZt+CHvkjsEcxa86g9zFdsOOCiezlqeLx1Q8TtmzY5Qb1v7YAJd+ug==, tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-darwin-arm64-1.2.4.tar.gz}
+@@ -1243 +1243 @@
+-    resolution: {tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-darwin-x64-1.2.4.tar.gz}
++    resolution: {integrity: sha512-kKENFPJsmcCApNQCClvu/CBfNZ2F3D7ne8QVfTQCNd4xOTAqbUSJIWjWk/O+8isR+Z7cRJel4bbDPkIPcAHfCg==, tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-darwin-x64-1.2.4.tar.gz}
+@@ -1249 +1249 @@
+-    resolution: {tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-linux-arm64-1.2.4.tar.gz}
++    resolution: {integrity: sha512-yO7Tjt8yDg7gD0nco7MTkmn47JVRS+NvES4kDYleommmyZpyXIFSqxn1uej80O9+HJrBZNCI3joIb8UoyFkDIw==, tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-linux-arm64-1.2.4.tar.gz}
+@@ -1255 +1255 @@
+-    resolution: {tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-linux-sse2-x64-1.2.4.tar.gz}
++    resolution: {integrity: sha512-uEDadTSKFHrkW+spQBKEE+cIBGA7niUbAs0tdpmiWsXnFjvcmPlNM6vBikDcgUtkor7I1hS2OFWUusJhjO6kew==, tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-linux-sse2-x64-1.2.4.tar.gz}
+@@ -1261 +1261 @@
+-    resolution: {tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-linux-x64-1.2.4.tar.gz}
++    resolution: {integrity: sha512-2BRxNvxW4ZmjilIsS2MPBygl6PAQVFc2GE0+4bFrtUuVuMJG/+xwstfBIHWVzZY8zc436RFNlg11uIxMIy7WcQ==, tarball: https://github.com/session-foundation/sharp-libvips/releases/download/v1.2.4/sharp-libvips-linux-x64-1.2.4.tar.gz}
+@@ -1267 +1267 @@
+-    resolution: {tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-linux-arm64-0.34.5.tgz}
++    resolution: {integrity: sha512-yffSwlxntiFtk4rcAZDRdX6nMTfW7W4W8+tEOYLSYYwzmPGaRo1uLsKxJQZs1a02HXD1ToXs1mx6KItMY78SQw==, tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-linux-arm64-0.34.5.tgz}
+@@ -1274 +1274 @@
+-    resolution: {tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-linux-sse2-x64-0.34.5.tgz}
++    resolution: {integrity: sha512-Is4HvNKBGw2wIJuyO9zxmDnpO+AAOitAMXw44ioasiDSi1haOBH6knGu4pII0zwzX2XjR+Wp3OyksXZ43xqFcw==, tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-linux-sse2-x64-0.34.5.tgz}
+@@ -1281 +1281 @@
+-    resolution: {tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-linux-x64-0.34.5.tgz}
++    resolution: {integrity: sha512-Lta92mZ5KsN1GmAdQSfpIXxRy44TSY6ZUIKaTPw0LSUl3LtrqPeMJAHLulZpEBRLBh6lW/Cv0AENtvWEVZtu1A==, tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-linux-x64-0.34.5.tgz}
+@@ -1288 +1288 @@
+-    resolution: {tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-win32-x64-0.34.5.tgz}
++    resolution: {integrity: sha512-NkWwtSB5y/F3ACj3cW284BhgXsP2KIdW8k0WWj4hqGGbZd3lE5zpcZYdcZjvOPQQkSSX2ePw88PQ5WrK2llCHQ==, tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/img-sharp-win32-x64-0.34.5.tgz}
+@@ -5209 +5209 @@
+-    resolution: {tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/sharp-0.34.5.tgz}
++    resolution: {integrity: sha512-sW1/dqImBRgiIdVf3ku68Ci6aFA2s1fXzEBDYxuuXZQwwWarAJZOzoFCXhWs5XGepLfrQ+T//jaxYqgPgkHQmA==, tarball: https://github.com/session-foundation/sharp/releases/download/v0.34.5/sharp-0.34.5.tgz}
diff --git a/pkgs/by-name/se/session-desktop/generate_pnpm_patch.py b/pkgs/by-name/se/session-desktop/generate_pnpm_patch.py
new file mode 100755
index 000000000000..63a4e1ab48e2
--- /dev/null
+++ b/pkgs/by-name/se/session-desktop/generate_pnpm_patch.py
@@ -0,0 +1,37 @@
+#!/usr/bin/env python3
+
+import base64
+import difflib
+import hashlib
+import os
+import re
+import sys
+import urllib.request
+
+_, lock_path, patch_path = sys.argv
+with open(lock_path, encoding="utf-8") as lockfile:
+  original_lines = lockfile.readlines()
+
+tarball_re = re.compile(r"^(\s*resolution: \{)(tarball: )(https://github\.com/[^}\s]+/releases/download/[^}\s]+)(\})")
+
+patched_lines = []
+for line in original_lines:
+  if match := tarball_re.match(line):
+    prefix, tarball, url, suffix = match.groups()
+    req = urllib.request.Request(url)
+    if 'GITHUB_TOKEN' in os.environ:
+      req.add_header('authorization', f'Bearer {os.environ['GITHUB_TOKEN']}')
+    data = urllib.request.urlopen(req, timeout=60).read()
+    integrity = base64.b64encode(hashlib.sha512(data).digest()).decode()
+    line = f"{prefix}integrity: sha512-{integrity}, {tarball}{url}{suffix}\n"
+  patched_lines.append(line)
+
+patch = "".join(difflib.unified_diff(
+  original_lines,
+  patched_lines,
+  fromfile="a/pnpm-lock.yaml",
+  tofile="b/pnpm-lock.yaml",
+  n=0,
+))
+with open(patch_path, "w", encoding="utf-8", newline="") as patch_file:
+  patch_file.write(patch)
diff --git a/pkgs/by-name/se/session-desktop/package.nix b/pkgs/by-name/se/session-desktop/package.nix
index cbab33cb6556..a7b36d1afd3e 100644
--- a/pkgs/by-name/se/session-desktop/package.nix
+++ b/pkgs/by-name/se/session-desktop/package.nix
@@ -106,7 +106,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "session-desktop";
-  version = "1.18.0";
+  version = "1.18.1";
   src =
     (fetchFromGitHub {
       owner = "session-foundation";
@@ -120,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
         rm -rf .git
         popd
       '';
-      hash = "sha256-xulsnbC3C7n+4hFeuzRS8XzzYTO6T2vR3jBxTkxHFHE=";
+      hash = "sha256-z60TQuZHrg7PW3CkNSvsWuYKoMW5ACJNf9I/R+wR4e8=";
     }).overrideAttrs
       (oldAttrs: {
         # https://github.com/NixOS/nixpkgs/issues/195117#issuecomment-1410398050
@@ -131,6 +131,10 @@ stdenv.mkDerivation (finalAttrs: {
         };
       });
 
+  # This upstream release's lockfile lacks integrity fields required by pnpm >= 10.34.1.
+  # Remove this packaging patch when updating to a source lockfile that includes them.
+  patches = [ ./add-pnpm-tarball-integrities.patch ];
+
   postPatch = ''
     # too restrictive Node version requirement
     jq 'del(.engines)' package.json > package.json.new
@@ -163,10 +167,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontUseCmakeConfigure = true;
   pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
+    inherit (finalAttrs)
+      patches
+      pname
+      src
+      version
+      ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-8z4EDHpsvM0AFbJy2JXoE4vjiLaDshTihMQsrQzXdEs=";
+    hash = "sha256-OHCiE2FtbQT0zo88n4aABnLS2gpi33rDCSMNc2FJLVc=";
   };
 
   buildPhase = ''
@@ -246,7 +255,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    broken = true;
     description = "Onion routing based messenger";
     mainProgram = "session-desktop";
     homepage = "https://getsession.org/";
diff --git a/pkgs/by-name/se/session-desktop/update.sh b/pkgs/by-name/se/session-desktop/update.sh
index 9199fdbff8db..cbd9d02f8d37 100755
--- a/pkgs/by-name/se/session-desktop/update.sh
+++ b/pkgs/by-name/se/session-desktop/update.sh
@@ -1,9 +1,14 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix-update yq
+#!nix-shell -i bash -p nix-update yq python3
 
 set -euo pipefail
 
-nix-update session-desktop
+oldVersion="$(nix-instantiate --eval --raw -A session-desktop.version)"
+nix-update --src-only session-desktop
+if [[ "$(nix-instantiate --eval --raw -A session-desktop.version)" = "$oldVersion" ]]; then
+  echo 'No new version' >&2
+  exit
+fi
 
 pnpmLock="$(nix-build -A session-desktop.src --no-out-link)/pnpm-lock.yaml"
 depVersion() {
@@ -11,4 +16,11 @@ depVersion() {
   yq -r ".packages | with_entries(select(.key | startswith(\"$name@\"))) | .[].version" "$pnpmLock"
 }
 
+# pnpm >= 10.34.1 requires integrity hashes for tarball dependencies
+# remove after upstream uses the new lockfile standards
+nixDir="$(dirname "$(nix-instantiate --eval --raw -A session-desktop.meta.position | cut -d: -f1)")"
+"$nixDir/generate_pnpm_patch.py" "$pnpmLock" "$nixDir/add-pnpm-tarball-integrities.patch"
+
+nix-update --no-src --version skip session-desktop
+
 nix-update session-desktop.passthru.libsession-util-nodejs --version "$(depVersion libsession_util_nodejs)"
