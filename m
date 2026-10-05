From: "Jakob Stender Guldberg" <jakob1379@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t3code: fix native addons failing to load under electron
Date: Mon, 05 Oct 2026 01:32:02 +0000
Message-ID: <570343.patch.e9fe6a678da7@nixpkgs.nixlore.dev>
In-Reply-To: <570343@nixpkgs.nixlore.dev>
References: <570343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570343/commits/e9fe6a678da77818adbc804d4788a1c7dcdd7719
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

node-pty 1.2.0-beta.15 ships prebuilt linux binaries instead of building
from source, and dontPatchELF leaves them without a RUNPATH for libstdc++.
Nixpkgs' electron doesn't load libstdc++, so the backend crashed on start
under ELECTRON_RUN_AS_NODE. Add the rpath to host-platform native addons.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/t3/t3code/unwrapped.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index bff05329d469..4430b63803aa 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -196,6 +196,14 @@ stdenv.mkDerivation (
       runHook postInstall
     '';
 
+    # With dontPatchELF, host-platform native addons (node-pty, sharp, ...) get
+    # no RUNPATH for libstdc++. Nixpkgs' Electron doesn't load libstdc++, so
+    # they fail to dlopen when the server runs under ELECTRON_RUN_AS_NODE.
+    postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+      find "$out"/libexec/t3code -name '*.node' -path '*linux-${stdenv.hostPlatform.node.arch}*' \
+        -exec patchelf --add-rpath ${lib.makeLibraryPath [ stdenv.cc.cc.lib ]} {} +
+    '';
+
     postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
       for shell in bash fish zsh; do
         installShellCompletion --cmd t3 --"$shell" <("$out/bin/t3" --completions "$shell")
