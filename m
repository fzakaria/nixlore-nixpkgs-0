From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/weblate: make wlc config file format compliant for wlc 1.17.0
Date: Tue, 17 Feb 2026 04:22:26 +0000
Message-ID: <491275.patch.9d6f5da912f2@nixpkgs.nixlore.dev>
In-Reply-To: <491275@nixpkgs.nixlore.dev>
References: <491275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491275/commits/9d6f5da912f2502a8acfde6c07167cf3cf6ac0fa
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/weblate.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/web-apps/weblate.nix b/nixos/tests/web-apps/weblate.nix
index 27df88621973..b73a7971353d 100644
--- a/nixos/tests/web-apps/weblate.nix
+++ b/nixos/tests/web-apps/weblate.nix
@@ -56,7 +56,8 @@ in
       environment.etc."xdg/weblate".text = ''
         [weblate]
         url = https://${serverDomain}/api/
-        key = ${apiToken}
+        [keys]
+        https://${serverDomain}/api/ = ${apiToken}
       '';
 
       networking.hosts."${nodes.server.networking.primaryIPAddress}" = [ "${serverDomain}" ];
