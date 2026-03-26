From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] netexec: apply patch for CVE-2026-27884
Date: Thu, 26 Mar 2026 13:38:02 +0000
Message-ID: <503745.patch.b52f03966227@nixpkgs.nixlore.dev>
In-Reply-To: <503745@nixpkgs.nixlore.dev>
References: <503745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503745/commits/b52f03966227f901e2399b68a6313a899e0a1f00
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #494755

Not-cherry-picked-because: unstable is using a different version and a
different set of dependencies.
---
 pkgs/by-name/ne/netexec/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ne/netexec/package.nix b/pkgs/by-name/ne/netexec/package.nix
index 858d52bf0e49..350aa2e5623e 100644
--- a/pkgs/by-name/ne/netexec/package.nix
+++ b/pkgs/by-name/ne/netexec/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   python312,
   writableTmpDirAsHomeHook,
 }:
@@ -45,6 +46,14 @@ python.pkgs.buildPythonApplication rec {
     "neo4j"
   ];
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2026-27884.patch";
+      url = "https://github.com/Pennyw0rth/NetExec/commit/7d027f2774d0520b322d60f9c99b9ab3edb4035e.patch";
+      hash = "sha256-2iVQypHbjPSH4Tg+TTLHuGFdN1MGVXIvt1Lfgc1QqJw=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail " @ git+https://github.com/fortra/impacket.git" "" \
