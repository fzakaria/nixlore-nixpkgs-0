From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediaharbor: set meta.platforms
Date: Mon, 07 Sep 2026 16:55:47 +0000
Message-ID: <560951.patch.fe55c67b87ce@nixpkgs.nixlore.dev>
In-Reply-To: <560951@nixpkgs.nixlore.dev>
References: <560951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560951/commits/fe55c67b87cef8e3e3089c59b79c7b07cfbb7484
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installPhase uses x86_64-unknown-linux-gnu,
so this package cannot build on other platforms.
---
 pkgs/by-name/me/mediaharbor/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/me/mediaharbor/package.nix b/pkgs/by-name/me/mediaharbor/package.nix
index 00aca70d202a..a1f54f646e5b 100644
--- a/pkgs/by-name/me/mediaharbor/package.nix
+++ b/pkgs/by-name/me/mediaharbor/package.nix
@@ -103,5 +103,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ idkdontaskm3 ];
     mainProgram = "mediaharbor";
+    platforms = [
+      "x86_64-linux"
+    ];
   };
 })
