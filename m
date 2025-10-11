From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinny-desktop: unbreak darwin
Date: Sat, 11 Oct 2025 09:09:18 +0000
Message-ID: <450942.patch.db2ebc894459@nixpkgs.nixlore.dev>
In-Reply-To: <450942@nixpkgs.nixlore.dev>
References: <450942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450942/commits/db2ebc894459ecd0c3ab4fe5c947a950ae7a1ee8
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinny-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
index 781874685b5f..81d2b034dad9 100644
--- a/pkgs/by-name/ci/cinny-desktop/package.nix
+++ b/pkgs/by-name/ci/cinny-desktop/package.nix
@@ -94,6 +94,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cinny";
     # Waiting for update to Tauri v2, webkitgtk_4_0 is deprecated
     # See https://github.com/cinnyapp/cinny-desktop/issues/398 and https://github.com/NixOS/nixpkgs/pull/450065
-    broken = true;
+    broken = stdenv.hostPlatform.isLinux;
   };
 })
