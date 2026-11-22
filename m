From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/30] crosvm: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:33 +0000
Message-ID: <591897.patch.19fc8a0fd72b@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/19fc8a0fd72b85e37ed6cef2f045a66069809862
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/cr/crosvm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crosvm/package.nix b/pkgs/by-name/cr/crosvm/package.nix
index d8f511a923a8..363220d784f1 100644
--- a/pkgs/by-name/cr/crosvm/package.nix
+++ b/pkgs/by-name/cr/crosvm/package.nix
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage {
         url = "https://chromium.googlesource.com/crosvm/crosvm.git";
         hardcodeZeroVersion = true;
       })}
-      exec ${lib.getExe nix-update} --version=skip
+      exec ${lib.getExe nix-update} --version=skip --no-src
     '';
 
     tests = {
