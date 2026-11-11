From: "BenZuckier" <ben@anterior.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/resolvconf: check if posix acl is supported or fallback
Date: Wed, 11 Nov 2026 03:27:41 +0000
Message-ID: <586540.patch.f6ea4c18a9fc@nixpkgs.nixlore.dev>
In-Reply-To: <586540@nixpkgs.nixlore.dev>
References: <586540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586540/commits/f6ea4c18a9fc83372f7a8326aecec726123def03
X-GitHub-Login: BenZuckier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/resolvconf.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/config/resolvconf.nix b/nixos/modules/config/resolvconf.nix
index 6b8a34f1a029..f761078c9264 100644
--- a/nixos/modules/config/resolvconf.nix
+++ b/nixos/modules/config/resolvconf.nix
@@ -200,10 +200,16 @@ in
           ${lib.getExe cfg.package} -u
           chgrp resolvconf ${lib.escapeShellArgs cfg.subscriberFiles}
           chmod g=u ${lib.escapeShellArgs cfg.subscriberFiles}
-          ${lib.getExe' pkgs.acl "setfacl"} -R \
-            -m group:resolvconf:rwx \
-            -m default:group:resolvconf:rwx \
-            /run/resolvconf
+
+          # check if POSIX ACLs supported
+          if ${lib.getExe' pkgs.acl "setfacl"} -R -m group:resolvconf:rwx /run/resolvconf 2>/dev/null; then
+            ${lib.getExe' pkgs.acl "setfacl"} -R \
+              -m group:resolvconf:rwx \
+              -m default:group:resolvconf:rwx \
+              /run/resolvconf
+          else
+            chmod 775 /run/resolvconf
+          fi
         '';
       };
 
