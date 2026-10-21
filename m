From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] materialgram: 7.0.5.1 -> 7.3.1.1
Date: Wed, 21 Oct 2026 01:15:34 +0000
Message-ID: <576625.patch.81c866b857c5@nixpkgs.nixlore.dev>
In-Reply-To: <576625@nixpkgs.nixlore.dev>
References: <576625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576625/commits/81c866b857c578106621424b84ac0b4431103a51
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kukuruzka165/materialgram/compare/v7.0.5.1...v7.3.1.1

Changelog: https://github.com/kukuruzka165/materialgram/releases/tag/v7.3.1.1
---
 pkgs/by-name/ma/materialgram/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/materialgram/package.nix b/pkgs/by-name/ma/materialgram/package.nix
index 03ffde0a42ab..0388376f4f20 100644
--- a/pkgs/by-name/ma/materialgram/package.nix
+++ b/pkgs/by-name/ma/materialgram/package.nix
@@ -2,6 +2,7 @@
   lib,
   telegram-desktop,
   fetchFromGitHub,
+  fetchpatch2,
   withWebkit ? true,
 }:
 
@@ -11,16 +12,24 @@ telegram-desktop.override {
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (
     finalAttrs: previousAttrs: {
       pname = "materialgram-unwrapped";
-      version = "7.0.5.1";
+      version = "7.3.1.1";
 
       src = fetchFromGitHub {
         owner = "kukuruzka165";
         repo = "materialgram";
-        hash = "sha256-OE7TbxFEYzTM2IB7HMokR3a+tsrg4n4cbHmRXPITykI=";
+        hash = "sha256-7ov8GtHTS8nUADwah8KEg9j88ksZ8Eb6SlZc3z83UaM=";
         tag = "v${finalAttrs.version}";
         fetchSubmodules = true;
       };
 
+      patches = [
+        # Fixed nixpkgs swift build missing runtime library paths
+        (fetchpatch2 {
+          url = "https://github.com/telegramdesktop/tdesktop/commit/e8a7ff26b34bc180c36a1a02b34a6c1d5878c3f5.patch?full_index=1";
+          hash = "sha256-3XPbKeSGqsRZcCNzxRt0weMPtycOQdiZ8yRhIU8lgA0=";
+        })
+      ];
+
       meta = previousAttrs.meta // {
         description = "Telegram Desktop fork with material icons and some improvements";
         longDescription = ''
@@ -35,9 +44,6 @@ telegram-desktop.override {
           stellessia
         ];
         mainProgram = "materialgram";
-        knownVulnerabilities = [
-          "CVE-2026-107181: Telegram Desktop before 7.2.9 IPC Record Injection File Exfiltration via interpret: Scheme"
-        ];
       };
     }
   );
