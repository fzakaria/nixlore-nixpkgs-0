From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcanberra: fix build failure on musl
Date: Wed, 10 Jun 2026 22:39:25 +0000
Message-ID: <530532.patch.f1de4cc1c201@nixpkgs.nixlore.dev>
In-Reply-To: <530532@nixpkgs.nixlore.dev>
References: <530532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530532/commits/f1de4cc1c20154f799e3ea09a477afeba6a97073
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcanberra/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/li/libcanberra/package.nix b/pkgs/by-name/li/libcanberra/package.nix
index c9148035ba31..151a8901550d 100644
--- a/pkgs/by-name/li/libcanberra/package.nix
+++ b/pkgs/by-name/li/libcanberra/package.nix
@@ -70,6 +70,18 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # musl doesn't provide ldconfig, so we bypass it
+  #
+  # We also bypass relinking as we dont need to do so and it causes
+  # a build failure when libcanberra-gtk3-module relinks against
+  # libcanberra-gtk3
+  postConfigure = lib.optionalString (stdenv.hostPlatform.isMusl) ''
+    substituteInPlace libtool \
+      --replace-fail 'ldconfig' 'true'
+    substituteInPlace libtool \
+      --replace-fail 'relink_command=' 'true; relink_command='
+  '';
+
   postInstall = ''
     for f in $out/lib/*.la; do
       sed 's|-lltdl|-L${libtool.lib}/lib -lltdl|' -i $f
