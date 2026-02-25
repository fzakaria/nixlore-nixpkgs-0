From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] bazaar: split into multiple outputs
Date: Wed, 25 Feb 2026 02:44:15 +0000
Message-ID: <493892.patch.520352c6e5e0@nixpkgs.nixlore.dev>
In-Reply-To: <493892@nixpkgs.nixlore.dev>
References: <493892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493892/commits/520352c6e5e03b448d0e613e99f51c933f283e78
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazaar/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
index f20c7d115173..260cacae8c1f 100644
--- a/pkgs/by-name/ba/bazaar/package.nix
+++ b/pkgs/by-name/ba/bazaar/package.nix
@@ -38,6 +38,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
+  outputs = [
+    "out"
+    # for libbge
+    "lib"
+    "dev"
+  ];
+
   src = fetchFromGitHub {
     owner = "bazaar-org";
     repo = "bazaar";
@@ -80,11 +87,21 @@ stdenv.mkDerivation (finalAttrs: {
     libsecret
   ];
 
-  # bazaar needs bazaar-dl-worker in path
+  postInstall = ''
+    moveToOutput bin/bge-demo $dev
+  '';
+
   preFixup = ''
     gappsWrapperArgs+=(
+      # bazaar needs bazaar-dl-worker in path
       --prefix PATH : $out/bin
+      --prefix LD_LIBRARY_PATH : $lib/lib
+      # gsettings schemas are moved to $lib
+      --prefix XDG_DATA_DIRS : $lib/share
     )
+
+    # isn't automatically picked out for some reason, while $dev/bin/bge-demo is...
+    wrapGApp $out/bin/bazaar
   '';
 
   passthru = {
