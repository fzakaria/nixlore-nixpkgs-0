From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vidmerger: remove with lib
Date: Sat, 30 Aug 2025 13:45:14 +0000
Message-ID: <438624.patch.423d5437d65e@nixpkgs.nixlore.dev>
In-Reply-To: <438624@nixpkgs.nixlore.dev>
References: <438624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438624/commits/423d5437d65e77194b38175863ac4a9505b068fa
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vidmerger/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vidmerger/package.nix b/pkgs/by-name/vi/vidmerger/package.nix
index e35f35496dd4..f4a7a2eef032 100644
--- a/pkgs/by-name/vi/vidmerger/package.nix
+++ b/pkgs/by-name/vi/vidmerger/package.nix
@@ -34,14 +34,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     extraArgs = [ "--generate-lockfile" ];
   };
 
-  meta = with lib; {
+  meta = {
     description = "Merge video & audio files via CLI";
     homepage = "https://github.com/TGotwig/vidmerger";
-    license = with licenses; [
+    license = with lib.licenses; [
       mit
       commons-clause
     ];
-    maintainers = with maintainers; [ ByteSudoer ];
+    maintainers = with lib.maintainers; [ ByteSudoer ];
     mainProgram = "vidmerger";
   };
 })
