From: "picnoir" <picnoir@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toot: fix build
Date: Sat, 24 Oct 2026 14:24:18 +0000
Message-ID: <578333.patch.a25ebbe857df@nixpkgs.nixlore.dev>
In-Reply-To: <578333@nixpkgs.nixlore.dev>
References: <578333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578333/commits/a25ebbe857df3a5becd10eefff4d47da652c4b6d
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relaxing the urwid dep that has been bumped to ~=4.0.

Toot works fine with urwid 4.0.
---
 pkgs/by-name/to/toot/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/to/toot/package.nix b/pkgs/by-name/to/toot/package.nix
index ff28fab52d3b..c008d893c9ae 100644
--- a/pkgs/by-name/to/toot/package.nix
+++ b/pkgs/by-name/to/toot/package.nix
@@ -37,6 +37,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pysocks
   ];
 
+  pythonRelaxDeps = [
+    # relax urwid~=3.0
+    "urwid"
+  ];
+
   checkPhase = ''
     runHook preCheck
     py.test
