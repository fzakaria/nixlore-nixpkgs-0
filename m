From: "spotdemo4" <me@trev.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang: add coreutils to launcher runtimePath
Date: Tue, 10 Nov 2026 19:07:43 +0000
Message-ID: <586330.patch.0fd15a3831c6@nixpkgs.nixlore.dev>
In-Reply-To: <586330@nixpkgs.nixlore.dev>
References: <586330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586330/commits/0fd15a3831c6efbf494e8d61f751241e59d7c6f6
X-GitHub-Login: spotdemo4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `erl` launcher script calls `dirname` and `basename`, but the
wrapper only put gawk and gnused on PATH, so running it without
coreutils in the inherited environment printed "command not found".

Resolves #563746

Assisted-by: Claude Code, claude-opus-5-5
---
 pkgs/development/interpreters/erlang/generic-builder.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index ab9eedebeaf4..d320647360d1 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -20,6 +20,7 @@
   odbcSupport ? false,
   parallelBuild ? true,
 
+  coreutils,
   fetchFromGitHub,
   gawk,
   gnum4,
@@ -72,6 +73,7 @@ let
       systemdSupport;
 
   runtimePath = lib.makeBinPath [
+    coreutils
     gawk
     gnused
   ];
