From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sstp: unstable-2023-03-25 -> 1.0.20
Date: Wed, 21 Oct 2026 12:27:20 +0000
Message-ID: <576815.patch.41022ebd6bd1@nixpkgs.nixlore.dev>
In-Reply-To: <576815@nixpkgs.nixlore.dev>
References: <576815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576815/commits/41022ebd6bd13cb984c999e6716c10b7017842a1
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/sstp-project/sstp-client/-/blob/1.0.20/ChangeLog

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/ss/sstp/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ss/sstp/package.nix b/pkgs/by-name/ss/sstp/package.nix
index cb13899797cc..0627824ce6d7 100644
--- a/pkgs/by-name/ss/sstp/package.nix
+++ b/pkgs/by-name/ss/sstp/package.nix
@@ -9,15 +9,15 @@
   autoreconfHook,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "sstp-client";
-  version = "unstable-2023-03-25";
+  version = "1.0.20";
 
   src = fetchFromGitLab {
     owner = "sstp-project";
     repo = "sstp-client";
-    rev = "3f7835df9ac5e84729903ca536cf65e4a7b04c6c";
-    hash = "sha256-8VF5thSABqf5SXEDCa+0dyDt7kVrQcs6deWLlYWM8dg=";
+    tag = finalAttrs.version;
+    hash = "sha256-6rylWUmZrQbDPPLvOth7rR0v6hu64Ia1crZhO/GcAoY=";
   };
 
   postPatch = ''
@@ -50,4 +50,4 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2Plus;
     mainProgram = "sstpc";
   };
-}
+})
