From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ear2ctl: add version test
Date: Tue, 08 Dec 2026 17:23:48 +0000
Message-ID: <599498.patch.8ce8621bb7fd@nixpkgs.nixlore.dev>
In-Reply-To: <599498@nixpkgs.nixlore.dev>
References: <599498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599498/commits/8ce8621bb7fd4a3e75d5a0b26adf60df12161519
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/ear2ctl/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ea/ear2ctl/package.nix b/pkgs/by-name/ea/ear2ctl/package.nix
index f991ebc4fee0..907b77d92297 100644
--- a/pkgs/by-name/ea/ear2ctl/package.nix
+++ b/pkgs/by-name/ea/ear2ctl/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   pkg-config,
   dbus,
+  testers,
   nix-update-script,
 }:
 
@@ -24,7 +25,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ dbus ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      version = "${finalAttrs.meta.mainProgram} ${finalAttrs.version}";
+    };
+  };
 
   meta = {
     description = "Linux controller for the Nothing Ear (2)";
