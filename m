From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trayscale: fix version number display
Date: Wed, 20 Aug 2025 07:52:32 +0000
Message-ID: <435201.patch.387149a7a7c4@nixpkgs.nixlore.dev>
In-Reply-To: <435201@nixpkgs.nixlore.dev>
References: <435201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435201/commits/387149a7a7c417ba48b4a3d485794061a7db6572
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this change, it displays "(devel)" in the version number

ref: https://github.com/DeedleFake/trayscale/commit/9948effb47c5e604e166d08799148656df24f729
---
 pkgs/by-name/tr/trayscale/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trayscale/package.nix b/pkgs/by-name/tr/trayscale/package.nix
index 1ad444e02763..8af27ffb52d3 100644
--- a/pkgs/by-name/tr/trayscale/package.nix
+++ b/pkgs/by-name/tr/trayscale/package.nix
@@ -28,7 +28,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X=deedles.dev/trayscale/internal/version.version=${version}"
+    "-X=deedles.dev/trayscale/internal/metadata.version=${version}"
   ];
 
   nativeBuildInputs = [
