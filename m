From: "Paul Jimenez" <pj@place.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentelemetry-collector: add preBuild check to catch stale sourceHash
Date: Sat, 30 May 2026 03:47:28 +0000
Message-ID: <525828.patch.3a89526ac39d@nixpkgs.nixlore.dev>
In-Reply-To: <525828@nixpkgs.nixlore.dev>
References: <525828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525828/commits/3a89526ac39d98857923e3e1fc3c19c36bc502bc
X-GitHub-Login: pjz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sourceHash values in releases.nix are fixed-output derivation
hashes that can silently go stale when the builder version is bumped,
causing binaries to be built from cached outdated sources that report
the wrong version at runtime. This happened on the nixos-unstable
branch where binaries reported v0.124.0 despite declaring v0.144.0.

Add a preBuild check that verifies every direct dependency listed in
the upstream releases manifest.yaml appears at the expected version in
the generated go.mod. This catches stale sourceHash values at build
time with a clear error message pointing to the fix.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 pkgs/tools/misc/opentelemetry-collector/releases.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/tools/misc/opentelemetry-collector/releases.nix b/pkgs/tools/misc/opentelemetry-collector/releases.nix
index db447e24cddd..a6d057ea9603 100644
--- a/pkgs/tools/misc/opentelemetry-collector/releases.nix
+++ b/pkgs/tools/misc/opentelemetry-collector/releases.nix
@@ -107,6 +107,18 @@ let
           "-w"
         ];
 
+        # Catch stale sourceHash: verify every direct dependency listed in
+        # the releases manifest appears at the expected version in the
+        # generated go.mod. If sourceHash is stale, the cached source will
+        # have old dep versions and this check will fail.
+        preBuild = ''
+          grep '^ *- gomod:' ${src}/distributions/${name}/manifest.yaml \
+            | sed 's/.*gomod: //' \
+            | while read -r expected; do
+                grep -q "$expected" go.mod || { echo "ERROR: ${name}: missing '$expected' in go.mod; sourceHash is likely stale. Set sourceHash = \"\" and rebuild."; exit 1; }
+              done
+        '';
+
         postInstall = ''
           # Fix binary name
           mv $out/bin/* $out/bin/$pname
