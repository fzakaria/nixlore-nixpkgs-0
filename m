From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/weblate: make wlc config file format compliant for wlc 1.17.0
Date: Tue, 05 May 2026 10:03:23 +0000
Message-ID: <516807.patch.1f1b96bd99a9@nixpkgs.nixlore.dev>
In-Reply-To: <516807@nixpkgs.nixlore.dev>
References: <516807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516807/commits/1f1b96bd99a93e9ec249ea3a88a7ed2310c3c368
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d6f5da912f2502a8acfde6c07167cf3cf6ac0fa)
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
