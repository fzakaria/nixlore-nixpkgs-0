From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] waydroid: 1.5.4 -> 1.6.1
Date: Thu, 01 Jan 2026 03:58:27 +0000
Message-ID: <475786.patch.31a124fd7227@nixpkgs.nixlore.dev>
In-Reply-To: <475786@nixpkgs.nixlore.dev>
References: <475786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475786/commits/31a124fd7227ba0399e3be2ec27d69332ba35ef8
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waydroid/package.nix | 28 ++++++++--------------------
 1 file changed, 8 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/wa/waydroid/package.nix b/pkgs/by-name/wa/waydroid/package.nix
index 4d6920f37407..8be28b6cc1ad 100644
--- a/pkgs/by-name/wa/waydroid/package.nix
+++ b/pkgs/by-name/wa/waydroid/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   python3Packages,
   dnsmasq,
   gawk,
@@ -23,24 +22,16 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "waydroid";
-  version = "1.5.4";
+  version = "1.6.1";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "waydroid";
     repo = "waydroid";
     tag = version;
-    hash = "sha256-K4uJ9MVmr5+7O1em1yUJXZj6H8bpfm2ZAE2uqgiyDBQ=";
+    hash = "sha256-2ywAgWYMQ7N2P4x/0maNUSn3pdaRAWyATaraRAGafxI=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/waydroid/waydroid/commit/af296c90a788dde0b33813b12607cfab2fa65b98.patch";
-      hash = "sha256-1vkEKk00dbBLbbBxZIhcoOYUP976SJlaWyzYSWBy0nU=";
-      revert = true;
-    })
-  ];
-
   nativeBuildInputs = [
     gobject-introspection
     wrapGAppsHook3
@@ -63,14 +54,11 @@ python3Packages.buildPythonApplication rec {
   dontWrapGApps = true;
 
   installFlags = [
-    "PREFIX=$(out)"
+    "PREFIX=${placeholder "out"}"
     "USE_SYSTEMD=0"
-    "SYSCONFDIR=$(out)/etc"
-  ];
-  postInstall = lib.optionalString withNftables ''
-    substituteInPlace $out/lib/waydroid/data/scripts/waydroid-net.sh \
-      --replace-fail 'LXC_USE_NFT="false"' 'LXC_USE_NFT="true"'
-  '';
+    "SYSCONFDIR=${placeholder "out"}/etc"
+  ]
+  ++ lib.optional withNftables "USE_NFTABLES=1";
 
   preFixup = ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
@@ -102,8 +90,8 @@ python3Packages.buildPythonApplication rec {
       )
     }"
 
-    substituteInPlace $out/lib/waydroid/tools/helpers/*.py \
-      --replace '"sh"' '"${runtimeShell}"'
+    substituteInPlace $out/lib/waydroid/tools/helpers/run.py $out/lib/waydroid/tools/helpers/lxc.py \
+      --replace-fail '"sh"' '"${runtimeShell}"'
   '';
 
   passthru.updateScript = nix-update-script { };
