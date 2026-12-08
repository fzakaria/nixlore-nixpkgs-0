From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.walkability: fix build
Date: Tue, 08 Dec 2026 10:40:06 +0000
Message-ID: <599173.patch.866c41776b3e@nixpkgs.nixlore.dev>
In-Reply-To: <599173@nixpkgs.nixlore.dev>
References: <599173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599173/commits/866c41776b3ead6b15ef0d92a1d1edc798f14c2f
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..5b873f4c971e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1119,6 +1119,10 @@ let
       pkg-config
       gdal # for gdal-config
     ];
+    walkability = with pkgs; [
+      cargo
+      rustc
+    ];
     watcher = with pkgs; [
       cmake
       which
