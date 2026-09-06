From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcr_3: fix build on musl
Date: Sun, 06 Sep 2026 21:18:04 +0000
Message-ID: <560695.patch.c0e07fbc6d63@nixpkgs.nixlore.dev>
In-Reply-To: <560695@nixpkgs.nixlore.dev>
References: <560695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560695/commits/c0e07fbc6d634f27a2e7672f917787a9929e6a3f
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcr_3/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gc/gcr_3/package.nix b/pkgs/by-name/gc/gcr_3/package.nix
index 62ed7cf25e9c..73ac2531c2c9 100644
--- a/pkgs/by-name/gc/gcr_3/package.nix
+++ b/pkgs/by-name/gc/gcr_3/package.nix
@@ -88,6 +88,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!systemdSupport) [
     "-Dsystemd=disabled"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isMusl [
+    "-Dc_args=-D_GNU_SOURCE"
   ];
 
   doCheck = false; # fails 21 out of 603 tests, needs dbus daemon
