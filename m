From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/xpra: link tests
Date: Fri, 27 Nov 2026 23:27:38 +0000
Message-ID: <594383.patch.b17b2b03bc27@nixpkgs.nixlore.dev>
In-Reply-To: <594383@nixpkgs.nixlore.dev>
References: <594383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594383/commits/b17b2b03bc27d186d352cccd60eae9de92191c9d
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/xp/xpra/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index 917b5f9f491c..abc74d3cb0b6 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   nix-update-script,
+  nixosTests,
   pkg-config,
   runCommand,
   writeText,
@@ -300,6 +301,7 @@ effectiveBuildPythonApplication (finalAttrs: {
 
   passthru = {
     inherit xf86videodummy;
+    tests = { inherit (nixosTests) xpra; };
     updateScript = nix-update-script { };
   };
 
