From: "Merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] materialgram: 7.0.5.1 -> 7.3.1.1
Date: Tue, 20 Oct 2026 23:51:54 +0000
Message-ID: <576599.patch.42bcac17024c@nixpkgs.nixlore.dev>
In-Reply-To: <576599@nixpkgs.nixlore.dev>
References: <576599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576599/commits/42bcac17024c7d2d02d99056eaef130963c84e52
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kukuruzka165/materialgram/releases/tag/v7.3.1.1

Remove the CVE-2026-107181 vulnerability marker because this release
includes the IPC record injection fix.

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/by-name/ma/materialgram/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/materialgram/package.nix b/pkgs/by-name/ma/materialgram/package.nix
index 03ffde0a42ab..0da07fbc7ff4 100644
--- a/pkgs/by-name/ma/materialgram/package.nix
+++ b/pkgs/by-name/ma/materialgram/package.nix
@@ -11,12 +11,12 @@ telegram-desktop.override {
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
@@ -35,9 +35,6 @@ telegram-desktop.override {
           stellessia
         ];
         mainProgram = "materialgram";
-        knownVulnerabilities = [
-          "CVE-2026-107181: Telegram Desktop before 7.2.9 IPC Record Injection File Exfiltration via interpret: Scheme"
-        ];
       };
     }
   );
