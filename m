From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanopb: keep nanopb_generator.py a Python script
Date: Tue, 08 Dec 2026 19:18:59 +0000
Message-ID: <599542.patch.7afcabb84c2a@nixpkgs.nixlore.dev>
In-Reply-To: <599542@nixpkgs.nixlore.dev>
References: <599542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599542/commits/7afcabb84c2aa2b1ec4553d2e90e8ce60461703d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/na/nanopb/generator.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/na/nanopb/generator.nix b/pkgs/by-name/na/nanopb/generator.nix
index dfc8769e6b59..a2b12afa37f2 100644
--- a/pkgs/by-name/na/nanopb/generator.nix
+++ b/pkgs/by-name/na/nanopb/generator.nix
@@ -40,5 +40,9 @@ stdenvNoCC.mkDerivation {
                      "from nanopb.generator.nanopb_generator import *"
 
     wrapPythonPrograms
+
+    # Callers such as CMake run nanopb_generator.py with their own Python, so it
+    # must stay a Python script; the patched script adds the module paths itself.
+    mv $out/bin/.nanopb_generator.py-wrapped $out/bin/nanopb_generator.py
   '';
 }
