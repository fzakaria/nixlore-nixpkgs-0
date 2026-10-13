From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dnscache: add postBuild option for the root directory
Date: Tue, 13 Oct 2026 03:01:33 +0000
Message-ID: <573460.patch.5f4c2f15eef6@nixpkgs.nixlore.dev>
In-Reply-To: <573460@nixpkgs.nixlore.dev>
References: <573460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573460/commits/5f4c2f15eef6f0a0e8589aad42183822721ec45e
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dnscache.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/services/networking/dnscache.nix b/nixos/modules/services/networking/dnscache.nix
index e234597211db..117389077b22 100644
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
@@ -89,6 +91,22 @@ in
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
+        '';
+        example = lib.literalExpression ''
+          '''
+            echo 1.2.3.4 > "$out/servers/example.org"
+          '''
+        '';
+      };
+
     };
   };
 
