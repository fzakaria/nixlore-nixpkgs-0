From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/dnscache: add postBuild option for the root directory
Date: Thu, 15 Oct 2026 03:00:36 +0000
Message-ID: <574229.patch.6a77ad81f751@nixpkgs.nixlore.dev>
In-Reply-To: <574229@nixpkgs.nixlore.dev>
References: <574229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574229/commits/6a77ad81f751abde82ce49805531cf9503b3a9c7
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dnscache.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/services/networking/dnscache.nix b/nixos/modules/services/networking/dnscache.nix
index e234597211db..15782f636593 100644
--- a/nixos/modules/services/networking/dnscache.nix
+++ b/nixos/modules/services/networking/dnscache.nix
@@ -30,6 +30,8 @@ let
       # symlink does not work here, due chroot
       cp ${cfg.package}/etc/dnsroots.global $out/servers/@;
     fi
+
+    ${cfg.postBuild}
   '';
 
 in
@@ -89,6 +91,21 @@ in
         '';
       };
 
+      postBuild = lib.mkOption {
+        default = "";
+        type = lib.types.lines;
+        description = ''
+          Shell commands run after the dnscache root directory has been
+          assembled. They execute during the build of the root with the
+          directory available as `$out`, allowing extra files to be
+          created.
+
+          This is typically only useful if you've also set `package` to a
+          dnscache variant that supports additional configuration data of some
+          kind.
+        '';
+      };
+
     };
   };
 
