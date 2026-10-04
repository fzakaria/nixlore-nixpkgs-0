From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vanilla-wiiu: fix updater
Date: Sun, 04 Oct 2026 17:21:14 +0000
Message-ID: <570222.patch.bf4720de687c@nixpkgs.nixlore.dev>
In-Reply-To: <570222@nixpkgs.nixlore.dev>
References: <570222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570222/commits/bf4720de687c43223f3bfa2d50a87d9b5c1715b7
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vanilla-wiiu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vanilla-wiiu/package.nix b/pkgs/by-name/va/vanilla-wiiu/package.nix
index 363f4fb0123b..cc97307bc62e 100644
--- a/pkgs/by-name/va/vanilla-wiiu/package.nix
+++ b/pkgs/by-name/va/vanilla-wiiu/package.nix
@@ -19,7 +19,7 @@
   libx11,
   libGL,
   libdrm,
-  gitUpdater,
+  unstableGitUpdater,
   replaceVars,
 }:
 stdenv.mkDerivation {
@@ -71,7 +71,7 @@ stdenv.mkDerivation {
     })
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
 
   meta = {
     description = "Software clone of the Wii U gamepad";
