From: "Lyndon Sanche" <lsanche@lyndeno.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astroid: fix build with boost 1.89
Date: Wed, 04 Mar 2026 13:37:30 +0000
Message-ID: <496566.patch.581d54929aa8@nixpkgs.nixlore.dev>
In-Reply-To: <496566@nixpkgs.nixlore.dev>
References: <496566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496566/commits/581d54929aa85e6d48ee5be503fa262c90f962ce
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/astroid/default.nix           | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/astroid/default.nix b/pkgs/applications/networking/mailreaders/astroid/default.nix
index 5cb96168fce9..d1dfbafa0dd7 100644
--- a/pkgs/applications/networking/mailreaders/astroid/default.nix
+++ b/pkgs/applications/networking/mailreaders/astroid/default.nix
@@ -19,6 +19,7 @@
   gsettings-desktop-schemas,
   gobject-introspection,
   python3,
+  fetchpatch,
 
   # vim to be used, should support the GUI mode.
   vim,
@@ -38,6 +39,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-FDStUt989sQXX6kpqStrdjOdAMlLAepcDba9ul9tcps=";
   };
 
+  patches = [
+    # Until next version, patch to build with boost 1.89
+    (fetchpatch {
+      url = "https://github.com/astroidmail/astroid/commit/b84962a7920aaa9b0cc4a85a0c9fd1802495b1bc.patch";
+      hash = "sha256-QO5hoWscSMcxWLjPn/NT2MaIKrgMvTJeutitm4GaKZY=";
+    })
+  ];
+
   postPatch = ''
     sed -i "s~gvim ~${vim}/bin/vim -g ~g" src/config.cc
     sed -i "s~ -geom 10x10~~g" src/config.cc
