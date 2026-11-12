From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenroom: fix build
Date: Thu, 12 Nov 2026 07:19:20 +0000
Message-ID: <587055.patch.b29b683ea357@nixpkgs.nixlore.dev>
In-Reply-To: <587055@nixpkgs.nixlore.dev>
References: <587055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587055/commits/b29b683ea357db9a8ff7edf357ec644f1d9b310a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ze/zenroom/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ze/zenroom/package.nix b/pkgs/by-name/ze/zenroom/package.nix
index 7982964b1d0b..d49e0ceec30c 100644
--- a/pkgs/by-name/ze/zenroom/package.nix
+++ b/pkgs/by-name/ze/zenroom/package.nix
@@ -48,6 +48,13 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     patchShebangs build/{embed-lualibs,meson_version.sh}
     patchShebangs test/
+
+    # test credentials in dcql.bats expired on 2026-10-31
+    # https://github.com/dyne/Zenroom/issues/1198
+    substituteInPlace build/meson.build \
+      --replace-fail \
+        "exclude = 'bindings_exec" \
+        "exclude = 'dcql bindings_exec"
   '';
 
   __structuredAttrs = true;
