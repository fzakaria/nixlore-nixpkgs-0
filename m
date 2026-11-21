From: "Sachin Sankar" <mail.sachinsankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] braa: 0.82 -> 0.90.1
Date: Sat, 21 Nov 2026 19:28:23 +0000
Message-ID: <591431.patch.4f66d36a218f@nixpkgs.nixlore.dev>
In-Reply-To: <591431@nixpkgs.nixlore.dev>
References: <591431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591431/commits/4f66d36a218fcfbad2221f15247e6261377f681a
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/braa/package.nix | 31 +++++++++++++++++++------------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/br/braa/package.nix b/pkgs/by-name/br/braa/package.nix
index d54ace91b763..1ee5225e194f 100644
--- a/pkgs/by-name/br/braa/package.nix
+++ b/pkgs/by-name/br/braa/package.nix
@@ -1,32 +1,39 @@
+# package.nix
 {
   lib,
   stdenv,
-  fetchzip,
-  zlib,
+  fetchFromGitHub,
 }:
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "braa";
-  version = "0.82";
+  version = "0.90.1";
 
-  src = fetchzip {
-    url = "http://s-tech.elsat.net.pl/braa/braa-${finalAttrs.version}.tar.gz";
-    hash = "sha256-GS3kk432BdGx/sLzzjXvotD9Qn4S3U4XtMmM0fWMhGA=";
+  src = fetchFromGitHub {
+    owner = "mteg";
+    repo = "braa";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5B5eq9HCt7WNvv5PkJnHBUaCYgs9iK63oPDyywPduxk=";
   };
 
-  buildInputs = [ zlib ];
-
   installPhase = ''
     runHook preInstall
-    install -Dm755 braa $out/bin/braa
+
+    install -Dm755 braa -t $out/bin
+
     runHook postInstall
   '';
 
   meta = {
-    description = "Mass snmp scanner";
-    homepage = "http://s-tech.elsat.net.pl";
+    description = "Mass SNMPv1/v2 scanner with its own SNMP stack, able to query thousands of hosts at once";
+    homepage = "https://github.com/mteg/braa";
+    changelog = "https://github.com/mteg/braa/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      sachin-sankar
+      bycEEE
+    ];
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ bycEEE ];
     mainProgram = "braa";
   };
 })
