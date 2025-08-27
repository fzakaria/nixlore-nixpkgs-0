From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmobile: set strictDeps, fix cross compilation
Date: Wed, 27 Aug 2025 22:52:58 +0000
Message-ID: <437700.patch.223b327fcc07@nixpkgs.nixlore.dev>
In-Reply-To: <437700@nixpkgs.nixlore.dev>
References: <437700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437700/commits/223b327fcc0775212bcc30a0bfb57c90ce5e3251
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmobile/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gm/gmobile/package.nix b/pkgs/by-name/gm/gmobile/package.nix
index c43f8a02e539..a3f9396fa137 100644
--- a/pkgs/by-name/gm/gmobile/package.nix
+++ b/pkgs/by-name/gm/gmobile/package.nix
@@ -35,16 +35,17 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     gobject-introspection
     udevCheckHook
+    vala
   ];
 
   buildInputs = [
     glib
     json-glib
     libuev
-    vala
   ];
 
   doInstallCheck = true;
+  strictDeps = true;
 
   passthru.updateScript = nix-update-script { };
 
