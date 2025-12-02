From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] buildstream: Remove unneeded dependencies
Date: Tue, 02 Dec 2025 21:50:57 +0000
Message-ID: <467283.patch.acdc89dcf10c@nixpkgs.nixlore.dev>
In-Reply-To: <467283@nixpkgs.nixlore.dev>
References: <467283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467283/commits/acdc89dcf10c281a691d54f2d893724cfaa855fd
X-GitHub-Login: dotlambda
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
