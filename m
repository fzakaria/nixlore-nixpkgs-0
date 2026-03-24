From: "Leonard-Orlando Jonathan Menzel" <leonard-orlando.jonathan.menzel@stud.th-luebeck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcamera: fix build for armv7l
Date: Tue, 24 Mar 2026 10:00:41 +0000
Message-ID: <502988.patch.5d4125718d4b@nixpkgs.nixlore.dev>
In-Reply-To: <502988@nixpkgs.nixlore.dev>
References: <502988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502988/commits/5d4125718d4b68a751a973efa4bf5839c64062d2
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcamera/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
index 7c7ae06fd369..8930cd4d6aee 100644
--- a/pkgs/by-name/li/libcamera/package.nix
+++ b/pkgs/by-name/li/libcamera/package.nix
@@ -122,7 +122,7 @@ stdenv.mkDerivation rec {
     # we can disable it here.
     "-Ddocumentation=disabled"
   ]
-  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+  ++ lib.optionals stdenv.hostPlatform.isAarch [
     # we don't have tensorflow-lite to build this
     "-Drpi-awb-nn=disabled"
   ];
