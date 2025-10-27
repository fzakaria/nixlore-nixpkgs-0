From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] eid-mw: enable `strictDeps`
Date: Mon, 27 Oct 2025 22:09:31 +0000
Message-ID: <456307.patch.6faf5ffc36c2@nixpkgs.nixlore.dev>
In-Reply-To: <456307@nixpkgs.nixlore.dev>
References: <456307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456307/commits/6faf5ffc36c2e1dc3f0c0ea821e827002d52d368
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eid-mw/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ei/eid-mw/package.nix b/pkgs/by-name/ei/eid-mw/package.nix
index 390827b40f40..dc50a7de3d05 100644
--- a/pkgs/by-name/ei/eid-mw/package.nix
+++ b/pkgs/by-name/ei/eid-mw/package.nix
@@ -38,22 +38,24 @@ stdenv.mkDerivation rec {
       --replace-fail 'p11kitcfdir=""' 'p11kitcfdir="'$out/share/p11-kit/modules'"'
   '';
 
+  strictDeps = true;
+
   nativeBuildInputs = [
-    wrapGAppsHook3
-    autoreconfHook
     autoconf-archive
-    pkg-config
+    autoreconfHook
+    libassuan
     makeBinaryWrapper
+    openssl
+    pkg-config
+    wrapGAppsHook3
   ];
 
   buildInputs = [
     curl
     gtk3
-    libassuan
     libbsd
     libproxy
     libxml2
-    openssl
     p11-kit
     pcsclite
   ];
