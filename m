From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: fix errors in watcher backend
Date: Thu, 22 Oct 2026 08:20:59 +0000
Message-ID: <577232.patch.e3ffb782f4e3@nixpkgs.nixlore.dev>
In-Reply-To: <577232@nixpkgs.nixlore.dev>
References: <577232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577232/commits/e3ffb782f4e36e0765671e0552efc81043b72d61
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds libc to `LD_LIBRARY_PATH` which is required by the watcher backend.
---
 pkgs/by-name/op/opencode/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 9347677f297c..9a9b6e28d896 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -164,7 +164,12 @@ stdenv.mkDerivation (finalAttrs: {
       wrapArgs+=(--prefix PATH : ${lib.makeBinPath [ sysctl ]})
     ''}
     ${lib.optionalString stdenv.hostPlatform.isLinux ''
-      wrapArgs+=(--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ wayland ]})
+      wrapArgs+=(--prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          stdenv.cc.cc
+          wayland
+        ]
+      })
     ''}
 
     wrapProgram $out/bin/opencode "''${wrapArgs[@]}"
