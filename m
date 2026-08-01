From: =?utf-8?q?Dawid_Pa=C4=87kowski?= <dawid@packowski.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wavelog: add passthru.tests
Date: Sat, 01 Aug 2026 21:51:00 +0000
Message-ID: <548232.patch.9ac006f569af@nixpkgs.nixlore.dev>
In-Reply-To: <548232@nixpkgs.nixlore.dev>
References: <548232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548232/commits/9ac006f569af62d8094e382177b2e51468c0931e
X-GitHub-Login: DawPac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wavelog/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wavelog/package.nix b/pkgs/by-name/wa/wavelog/package.nix
index 4ae49f9f2976..fb2ea3bf0c3f 100644
--- a/pkgs/by-name/wa/wavelog/package.nix
+++ b/pkgs/by-name/wa/wavelog/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchFromGitHub,
   nix-update-script,
+  nixosTests,
   php,
 }:
 
@@ -23,7 +24,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) wavelog; };
+  };
 
   meta = {
     description = "Webbased Amateur Radio Logging Software";
