From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python3Packages.libfdt: fix build with SWIG 4.5
Date: Mon, 16 Nov 2026 08:25:12 +0000
Message-ID: <588926.patch.9f36d8c65dc6@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926/commits/9f36d8c65dc6daa94f50d61a2371c78c0d09f42f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtc/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/dt/dtc/package.nix b/pkgs/by-name/dt/dtc/package.nix
index ac0bfd8a6eb0..23df930f373e 100644
--- a/pkgs/by-name/dt/dtc/package.nix
+++ b/pkgs/by-name/dt/dtc/package.nix
@@ -50,6 +50,13 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./python-path.patch {
       python_bin = lib.getExe python;
     })
+
+    # Fix build with SWIG 4.5
+    # FIXME: remove with next update
+    (fetchpatch2 {
+      url = "https://github.com/dgibson/dtc/commit/5008d1d6a356b8d0a78060da2e1021507d529cff.patch?full_index=1";
+      hash = "sha256-vHZL9kzLOWVeULZCr6DtDm90IZI7aQWS77F/LvHU5ro=";
+    })
   ];
 
   nativeBuildInputs = [
