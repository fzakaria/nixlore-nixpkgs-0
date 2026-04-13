From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools.buildLayeredImage: propagate streamImage's passthru
Date: Mon, 13 Apr 2026 16:48:22 +0000
Message-ID: <509625.patch.a3ef615c637d@nixpkgs.nixlore.dev>
In-Reply-To: <509625@nixpkgs.nixlore.dev>
References: <509625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509625/commits/a3ef615c637dca337ba980c382cc59a0bc2f1077
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 92e003c64afb..adb13a7f457a 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -592,7 +592,7 @@ rec {
     in
     runCommand "${baseNameOf name}.tar${compress.ext}" {
       inherit (stream) imageName;
-      passthru = {
+      passthru = stream.passthru // {
         inherit (stream) imageTag;
         inherit stream;
       };
