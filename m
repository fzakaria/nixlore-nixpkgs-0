From: "Peter Retzlaff" <pe.retzlaff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pihole-ftl: fix pihole/versions
Date: Sun, 15 Nov 2026 18:59:00 +0000
Message-ID: <588703.patch.10aa730d25a7@nixpkgs.nixlore.dev>
In-Reply-To: <588703@nixpkgs.nixlore.dev>
References: <588703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588703/commits/10aa730d25a7c8d7c7a8a0dd2e7f8e410a64066a
X-GitHub-Login: peret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 03e80fad800b1c24cde3c8ba81892b0a8ce785ee updated the pihole
package to override the src attribute. This commit fixes the pihole-ftl
service to correctly access the src tag, after this change.
---
 nixos/modules/services/networking/pihole-ftl.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
index fbdac1500794..a5c22bd97608 100644
--- a/nixos/modules/services/networking/pihole-ftl.nix
+++ b/nixos/modules/services/networking/pihole-ftl.nix
@@ -507,7 +507,7 @@ in
       };
 
       "pihole/versions".text = ''
-        CORE_VERSION=${cfg.piholePackage.src.src.tag}
+        CORE_VERSION=${cfg.piholePackage.src.tag}
         FTL_VERSION=${cfg.package.src.tag}
       '';
     };
