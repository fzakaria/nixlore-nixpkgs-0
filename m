From: "Joy Lee" <rkr0k0r@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bintools-wrapper: add bare ld symlink for pseudo-cross builds
Date: Sat, 30 May 2026 20:15:58 +0000
Message-ID: <526112.patch.b957e2184198@nixpkgs.nixlore.dev>
In-Reply-To: <526112@nixpkgs.nixlore.dev>
References: <526112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526112/commits/b957e2184198dfb9ce4930a6a38f211be871f65a
X-GitHub-Login: R0K0R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When hostPlatform and buildPlatform share the same config string but
differ in gcc.arch (pseudo-cross), nixpkgs builds a prefixed
bintools-wrapper. GCC's collect2 identifies build==target by config
string alone and calls bare `ld` — which doesn't exist in the wrapper,
causing `collect2: fatal error: cannot find 'ld'`.

Adds bare `ld` -> `${targetPrefix}ld` symlink when targetPrefix is
non-empty but config strings match.

Assisted-by: Claude claude-sonnet-4-6 (Anthropic)
---
 pkgs/build-support/bintools-wrapper/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 1a9ce996c0dd..7fda7de441a1 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -267,6 +267,19 @@ stdenvNoCC.mkDerivation {
       wrap ${targetPrefix}ld ${./ld-wrapper.sh} ''${ld:-$ldPath/${targetPrefix}ld}${exeSuffix}
     fi
 
+    ${optionalString (targetPrefix != "" && targetPlatform.config == stdenvNoCC.hostPlatform.config) ''
+      # Pseudo-cross: targetPlatform.config == hostPlatform.config but gcc.arch differs
+      # (e.g. x86_64-unknown-linux-gnu with meteorlake vs generic). GCC's collect2
+      # identifies build==target by config string alone and calls bare `ld`, not the
+      # prefixed one. Symlink bare `ld` -> `${targetPrefix}ld` so collect2 finds it.
+      if [ -e "$out/bin/${targetPrefix}ld${exeSuffix}" ]; then
+        ln -sf "${targetPrefix}ld${exeSuffix}" "$out/bin/ld${exeSuffix}"
+      fi
+      if [ -e "$out/bin/${targetPrefix}ld.bfd${exeSuffix}" ]; then
+        ln -sf "${targetPrefix}ld.bfd${exeSuffix}" "$out/bin/ld.bfd${exeSuffix}"
+      fi
+    ''}
+
     for variant in $ldPath/${targetPrefix}ld.*${exeSuffix}; do
       basename=$(basename "${if exeSuffix != "" then "\${variant%${exeSuffix}}" else "$variant"}")
       wrap $basename ${./ld-wrapper.sh} $variant
