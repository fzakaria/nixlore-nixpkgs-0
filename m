From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbytes: build shared libs
Date: Mon, 26 Jan 2026 23:32:37 +0000
Message-ID: <484212.patch.7f7a5d664de4@nixpkgs.nixlore.dev>
In-Reply-To: <484212@nixpkgs.nixlore.dev>
References: <484212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484212/commits/7f7a5d664de4ffb76e8d7524fd3537168e858d9d
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbytes/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nb/nbytes/package.nix b/pkgs/by-name/nb/nbytes/package.nix
index 5cb94ca957e8..6ab3d850ce3c 100644
--- a/pkgs/by-name/nb/nbytes/package.nix
+++ b/pkgs/by-name/nb/nbytes/package.nix
@@ -44,6 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
     gtest
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
   passthru = {
     updateScript = nix-update-script { };
 
