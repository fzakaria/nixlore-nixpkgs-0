From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libcap: use finalAttrs
Date: Sun, 27 Sep 2026 19:46:06 +0000
Message-ID: <567615.patch.ffda97332f02@nixpkgs.nixlore.dev>
In-Reply-To: <567615@nixpkgs.nixlore.dev>
References: <567615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567615/commits/ffda97332f02c2aa852785188a5fcaeeb60176a9
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcap/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libcap/package.nix b/pkgs/by-name/li/libcap/package.nix
index 19dc58048530..190e4ee070af 100644
--- a/pkgs/by-name/li/libcap/package.nix
+++ b/pkgs/by-name/li/libcap/package.nix
@@ -28,12 +28,12 @@
 
 assert usePam -> pam != null;
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libcap";
   version = "2.78";
 
   src = fetchurl {
-    url = "mirror://kernel/linux/libs/security/linux-privs/libcap2/${pname}-${version}.tar.xz";
+    url = "mirror://kernel/linux/libs/security/linux-privs/libcap2/libcap-${finalAttrs.version}.tar.xz";
     hash = "sha256-DWIeVi/ZMsz2e5Zg+wGORopoPXuCdUHfJ4EyKMmWuxE=";
   };
 
@@ -94,8 +94,8 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     ${lib.optionalString (!isStatic) ''rm "$lib"/lib/*.a''}
-    mkdir -p "$doc/share/doc/${pname}-${version}"
-    cp License "$doc/share/doc/${pname}-${version}/"
+    mkdir -p "$doc/share/doc/libcap-${finalAttrs.version}"
+    cp License "$doc/share/doc/libcap-${finalAttrs.version}/"
   ''
   + lib.optionalString usePam ''
     mkdir -p "$pam/lib/security"
@@ -135,6 +135,6 @@ stdenv.mkDerivation rec {
       "libcap"
       "libpsx"
     ];
-    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "libcap_project" version;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "libcap_project" finalAttrs.version;
   };
-}
+})
