From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wandb: relax protobuf dependency
Date: Thu, 19 Mar 2026 17:58:28 +0000
Message-ID: <501376.patch.c92d95758615@nixpkgs.nixlore.dev>
In-Reply-To: <501376@nixpkgs.nixlore.dev>
References: <501376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501376/commits/c92d957586154561dd591bcb9fc42160fa099584
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supports protobuf 7.
---
 pkgs/development/python-modules/wandb/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index efce4dd939c3..df12a0c3af7f 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -191,6 +191,11 @@ buildPythonPackage (finalAttrs: {
     hatchling
   ];
 
+  # Protobuf 7 is not compatible with the current version of wandb
+  pythonRelaxDeps = [
+    "protobuf"
+  ];
+
   dependencies = [
     click
     gitpython
