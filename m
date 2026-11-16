From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daikhan: fix parallel build race on generated metainfo
Date: Mon, 16 Nov 2026 23:28:59 +0000
Message-ID: <589230.patch.3506af49987e@nixpkgs.nixlore.dev>
In-Reply-To: <589230@nixpkgs.nixlore.dev>
References: <589230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589230/commits/3506af49987ec4f84d403bda4d40bf5e8f217e8a
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daikhan/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/da/daikhan/package.nix b/pkgs/by-name/da/daikhan/package.nix
index 1546f2658135..25bed309522d 100644
--- a/pkgs/by-name/da/daikhan/package.nix
+++ b/pkgs/by-name/da/daikhan/package.nix
@@ -29,6 +29,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-6Y2+4WUrbtzHin0UhTy6Iw4J7eY1glZU9CCv2mv10gI=";
   };
 
+  postPatch = ''
+    # gresource includes the generated metainfo file but doesn't depend on it, which races under low parallelism
+    substituteInPlace src/meson.build \
+      --replace-fail "dependencies: blueprints," "dependencies: [blueprints, metainfo_file],"
+  '';
+
   nativeBuildInputs = [
     meson
     ninja
