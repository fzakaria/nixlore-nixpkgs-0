From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yosys-bluespec: fix build with yosys 0.71
Date: Thu, 12 Nov 2026 20:15:48 +0000
Message-ID: <587357.patch.2b4dd2d820e3@nixpkgs.nixlore.dev>
In-Reply-To: <587357@nixpkgs.nixlore.dev>
References: <587357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587357/commits/2b4dd2d820e3e9624b59fc5299d94fa3854d9198
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/by-name/yo/yosys-bluespec/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/yo/yosys-bluespec/package.nix b/pkgs/by-name/yo/yosys-bluespec/package.nix
index 84a31eb5b12f..36047887af0d 100644
--- a/pkgs/by-name/yo/yosys-bluespec/package.nix
+++ b/pkgs/by-name/yo/yosys-bluespec/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   yosys,
   readline,
@@ -21,6 +22,15 @@ stdenv.mkDerivation {
     sha256 = "sha256-3cNFP/k4JsgLyUQHWU10Htl2Rh0staAcA3R4piD6hDE=";
   };
 
+  patches = [
+    # https://github.com/thoughtpolice/yosys-bluespec/pull/14
+    (fetchpatch {
+      name = "fix-build-with-yosys-0.71.patch";
+      url = "https://github.com/thoughtpolice/yosys-bluespec/pull/14/commits/237f62881999c20dc01b494348692c83ff4f432d.patch";
+      hash = "sha256-mvLHomdenoUpJ5SR9rQbR+mlodz/N0BTFugkU0Q9YR4=";
+    })
+  ];
+
   # yosys >=0.67 headers require C++20; the Makefile otherwise pins c++17.
   postPatch = ''
     substituteInPlace Makefile \
