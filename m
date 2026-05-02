From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dnscache: Add option to put extra files into the chroot
Date: Sat, 02 May 2026 18:09:08 +0000
Message-ID: <515923.patch.a02100c2e81e@nixpkgs.nixlore.dev>
In-Reply-To: <515923@nixpkgs.nixlore.dev>
References: <515923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515923/commits/a02100c2e81e3c99d6cc339210812a97e84821e7
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/dnscache.nix  | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dnscache.nix b/nixos/modules/services/networking/dnscache.nix
index 50e2fbd57921..dec65fe87272 100644
--- a/nixos/modules/services/networking/dnscache.nix
+++ b/nixos/modules/services/networking/dnscache.nix
@@ -6,8 +6,12 @@
 }:
 let
   cfg = config.services.dnscache;
+  env = {
+    preferLocalBuild = true;
+    inherit (cfg) extraRootFiles;
+  };
 
-  dnscache-root = pkgs.runCommand "dnscache-root" { preferLocalBuild = true; } ''
+  dnscache-root = pkgs.runCommand "dnscache-root" env ''
     mkdir -p $out/{servers,ip}
 
     ${lib.concatMapStrings (ip: ''
@@ -30,6 +34,10 @@ let
       # symlink does not work here, due chroot
       cp ${pkgs.djbdns}/etc/dnsroots.global $out/servers/@;
     fi
+
+    if [ -n "$extraRootFiles" ] ; then
+       cp "$extraRootFiles"/* $out
+    fi
   '';
 
 in
@@ -75,6 +83,19 @@ in
             "example.com" = ["192.168.100.100"];
           }
         '';
+
+      };
+
+      extraRootFiles = lib.mkOption {
+        default = null;
+        type = lib.types.nullOr lib.types.pathInStore;
+        description = ''
+          Directory with additional files to copy into the server chroot.
+
+          Vanilla dnscahe does not recognize any files other than those managed by other
+          options of this service, but that option might be necessary if additional
+          patches were applied to the "djbdns" package via nixpkgs overlay.
+        '';
       };
 
       forwardOnly = lib.mkOption {
