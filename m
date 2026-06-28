From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backgroundremover: 0.3.4 -> 0.4.4
Date: Sun, 28 Jun 2026 14:20:32 +0000
Message-ID: <536318.patch.2c17860543b6@nixpkgs.nixlore.dev>
In-Reply-To: <536318@nixpkgs.nixlore.dev>
References: <536318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536318/commits/2c17860543b622696bafc6c73ed2d049048e4ddd
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nadermx/backgroundremover/releases/tag/v0.4.4

Add flask and pillow-heif to match upstream requirements.txt so
pythonRuntimeDepsCheckHook succeeds (nixpkgs-update 2026-06-28 failure).

Signed-off-by: lucasew <lucas59356@gmail.com>
Assisted-by: Grok Build / Grok 4.3 (xAI)
---
 pkgs/by-name/ba/backgroundremover/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/backgroundremover/package.nix b/pkgs/by-name/ba/backgroundremover/package.nix
index b46784154509..a43c97fcd594 100644
--- a/pkgs/by-name/ba/backgroundremover/package.nix
+++ b/pkgs/by-name/ba/backgroundremover/package.nix
@@ -12,7 +12,7 @@ let
   p = python3.pkgs;
   self = p.buildPythonApplication rec {
     pname = "backgroundremover";
-    version = "0.3.4";
+    version = "0.4.4";
     pyproject = true;
 
     build-system = [
@@ -23,7 +23,7 @@ let
       owner = "nadermx";
       repo = "backgroundremover";
       tag = "v${version}";
-      hash = "sha256-7C31wlokX3M4csZ4ZbOqxowQvh8DMQJJcENKgQWNTa8=";
+      hash = "sha256-S6irFkNw+5HHr3ziMRxaeg3QoXWe1qqf10CGTTHKpb4=";
     };
 
     models = runCommand "background-remover-models" { } ''
@@ -51,12 +51,14 @@ let
       p.ffmpeg-python
       p.filelock
       p.filetype
+      p.flask
       p.hsh
       p.idna
       p.more-itertools
       p.moviepy
       p.numpy
       p.pillow
+      p.pillow-heif
       p.pymatting
       p.pysocks
       p.requests
