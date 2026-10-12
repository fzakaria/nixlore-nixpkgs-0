From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microcad: add riscv64-linux support
Date: Mon, 12 Oct 2026 22:35:10 +0000
Message-ID: <573407.patch.5b54fb23e240@nixpkgs.nixlore.dev>
In-Reply-To: <573407@nixpkgs.nixlore.dev>
References: <573407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573407/commits/5b54fb23e240dfca808db1c1ab0bdf96691949ff
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microcad/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/mi/microcad/package.nix b/pkgs/by-name/mi/microcad/package.nix
index beb30853c157..7e7611b8e123 100644
--- a/pkgs/by-name/mi/microcad/package.nix
+++ b/pkgs/by-name/mi/microcad/package.nix
@@ -40,11 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.agpl3Plus;
     mainProgram = "microcad";
     donationPage = "https://opencollective.com/microcad/donate";
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ]
-    ++ lib.platforms.darwin;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ fred441a ];
   };
 })
