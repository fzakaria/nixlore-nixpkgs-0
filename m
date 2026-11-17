From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] dotnet.mkNugetSource: run python with -P
Date: Tue, 17 Nov 2026 18:55:48 +0000
Message-ID: <589612.patch.635248bee34c@nixpkgs.nixlore.dev>
In-Reply-To: <589612@nixpkgs.nixlore.dev>
References: <589612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589612/commits/635248bee34c42b678e2df0e6823c4f9926aaf48
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python puts the directory of the script at the front of sys.path.
The script is a file at the root of the store, so sys.path[0] is /nix/store.
The first import then lists all of /nix/store.
In some sandboxes, that listing takes many minutes.
The -P flag tells Python not to add the script directory to sys.path.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/build-support/dotnet/make-nuget-source/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/make-nuget-source/default.nix b/pkgs/build-support/dotnet/make-nuget-source/default.nix
index fe8814eeb2e2..81c828e206e7 100644
--- a/pkgs/build-support/dotnet/make-nuget-source/default.nix
+++ b/pkgs/build-support/dotnet/make-nuget-source/default.nix
@@ -28,7 +28,7 @@ stdenvNoCC.mkDerivation (
 
         # Generates a list of all licenses' spdx ids, if available.
         # Note that this currently ignores any license provided in plain text (e.g. "LICENSE.txt")
-        python ${./extract-licenses-from-nupkgs.py} $out/lib > $out/share/licenses
+        python -P ${./extract-licenses-from-nupkgs.py} $out/lib > $out/share/licenses
       '';
 
       meta.description = description;
