From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] owi: add combined smtml, owi updateScript
Date: Tue, 17 Feb 2026 13:56:40 +0000
Message-ID: <491398.patch.6465ed18ea06@nixpkgs.nixlore.dev>
In-Reply-To: <491398@nixpkgs.nixlore.dev>
References: <491398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491398/commits/6465ed18ea0622762b90f43cf6d1c07807e36ef0
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to keep these packages in sync in order to build correctly.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ow/owi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
index 5d55e5f57e2b..278e5212e79b 100644
--- a/pkgs/by-name/ow/owi/package.nix
+++ b/pkgs/by-name/ow/owi/package.nix
@@ -74,7 +74,7 @@ ocamlPackages.buildDunePackage {
   doCheck = false;
 
   passthru = {
-    updateScript = unstableGitUpdater { };
+    updateScript = ocamlPackages.smtml.passthru.updateScript;
     tests = { inherit (nixosTests) owi; };
   };
 
