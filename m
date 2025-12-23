From: "Joshua Manchester" <JManch@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tlp: 1.8.0 -> 1.9.0
Date: Tue, 23 Dec 2025 17:27:32 +0000
Message-ID: <473626.patch.a12ff649034b@nixpkgs.nixlore.dev>
In-Reply-To: <473626@nixpkgs.nixlore.dev>
References: <473626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473626/commits/a12ff649034b2bee562bb08a6299be9ad45a170d
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linrunner/TLP/releases/tag/1.9.0
---
 pkgs/tools/misc/tlp/default.nix | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
index d89d12f1b735..5f97690fbbe2 100644
--- a/pkgs/tools/misc/tlp/default.nix
+++ b/pkgs/tools/misc/tlp/default.nix
@@ -24,16 +24,19 @@
   # RDW only works with NetworkManager, and thus is optional with default off
   enableRDW ? false,
   networkmanager,
+  enablePD ? false,
+  python3,
+  glib,
 }:
 stdenv.mkDerivation rec {
   pname = "tlp";
-  version = "1.8.0";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "linrunner";
     repo = "TLP";
     rev = version;
-    hash = "sha256-Bqg0IwLh3XIVJd2VkPQFDCZ/hVrzRFrRLlSHJXlJGWU=";
+    hash = "sha256-aM/4+cgtUe6qv3MNT4moXvNzqG5gKvwMbg14L8ifWlc=";
   };
 
   # XXX: See patch files for relevant explanations.
@@ -46,7 +49,18 @@ stdenv.mkDerivation rec {
     substituteInPlace Makefile --replace-fail ' ?= /usr/' ' ?= /'
   '';
 
-  buildInputs = [ perl ];
+  buildInputs = [
+    perl
+  ]
+  ++ lib.optional enablePD (
+    python3.withPackages (
+      ps: with ps; [
+        dbus-python
+        pygobject3
+      ]
+    )
+  );
+
   nativeBuildInputs = [
     makeWrapper
     udevCheckHook
@@ -74,7 +88,8 @@ stdenv.mkDerivation rec {
   ++ lib.optionals enableRDW [
     "install-rdw"
     "install-man-rdw"
-  ];
+  ]
+  ++ lib.optional enablePD "install-pd";
 
   doCheck = true;
   nativeCheckInputs = [
@@ -106,6 +121,7 @@ stdenv.mkDerivation rec {
           util-linux
         ]
         ++ lib.optional enableRDW networkmanager
+        ++ lib.optional enablePD glib
         ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform x86_energy_perf_policy) x86_energy_perf_policy
       );
     in
@@ -129,11 +145,15 @@ stdenv.mkDerivation rec {
         $out/share/tlp/tlp-func-base
       )
       for f in "''${fixup_bash[@]}"; do
+        [[ "$f" =~ bin/(tlp-pd|tlpctl)$ ]] && continue
         sed -i '2iexport PATH=${paths}:$PATH' "$f"
       done
 
       rm -rf $out/var
       rm -rf $out/share/metainfo
+    ''
+    + lib.optionalString enablePD ''
+      wrapProgram $out/sbin/tlp-pd --prefix PATH : "$out/bin"
     '';
 
   meta = {
