From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildstream: Remove unneeded dependencies
Date: Sun, 30 Nov 2025 21:36:03 +0000
Message-ID: <466667.patch.acdc89dcf10c@nixpkgs.nixlore.dev>
In-Reply-To: <466667@nixpkgs.nixlore.dev>
References: <466667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466667/commits/acdc89dcf10c281a691d54f2d893724cfaa855fd
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small bugfix to the BuildStream package, as `dulwich` is currently
broken when using `bst source track` on `git_repo` sources.

At the same time, I've trimmed a few of the dependencies that aren't a
strict dependency of BuildStream from the derivation.
---
 pkgs/by-name/bu/buildstream/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
index 90d576b83741..08abf06bf431 100644
--- a/pkgs/by-name/bu/buildstream/package.nix
+++ b/pkgs/by-name/bu/buildstream/package.nix
@@ -46,7 +46,6 @@ python3Packages.buildPythonApplication rec {
   ]
   ++ (with python3Packages; [
     click
-    dulwich
     grpcio
     jinja2
     markupsafe
@@ -55,10 +54,8 @@ python3Packages.buildPythonApplication rec {
     protobuf
     psutil
     pyroaring
-    requests
     ruamel-yaml
     ruamel-yaml-clib
-    tomlkit
     ujson
   ])
   ++ lib.optionals enableBuildstreamPlugins [
