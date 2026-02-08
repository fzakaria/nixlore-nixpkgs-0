From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htop: split man output
Date: Sun, 08 Feb 2026 15:27:41 +0000
Message-ID: <488367.patch.a23aff926f64@nixpkgs.nixlore.dev>
In-Reply-To: <488367@nixpkgs.nixlore.dev>
References: <488367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488367/commits/a23aff926f64f6a690df622d15c980659c4797d6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htop/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ht/htop/package.nix b/pkgs/by-name/ht/htop/package.nix
index 61aa17313e6a..55a8c08f49be 100644
--- a/pkgs/by-name/ht/htop/package.nix
+++ b/pkgs/by-name/ht/htop/package.nix
@@ -70,6 +70,11 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional sensorsSupport "--enable-sensors";
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   postFixup =
     let
       optionalPatch = pred: so: lib.optionalString pred "patchelf --add-needed ${so} $out/bin/htop";
