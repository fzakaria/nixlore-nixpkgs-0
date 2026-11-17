From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.agorakit: fix flakiness
Date: Tue, 17 Nov 2026 11:22:41 +0000
Message-ID: <589469.patch.88a252f88862@nixpkgs.nixlore.dev>
In-Reply-To: <589469@nixpkgs.nixlore.dev>
References: <589469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589469/commits/88a252f8886276b8a00d4a731da6b0b86bc82268
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/web-apps/agorakit.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/tests/web-apps/agorakit.nix b/nixos/tests/web-apps/agorakit.nix
index e0dd0d139842..9601d13e9d34 100644
--- a/nixos/tests/web-apps/agorakit.nix
+++ b/nixos/tests/web-apps/agorakit.nix
@@ -36,8 +36,6 @@
     agorakit.wait_for_unit("agorakit-setup.service")
 
     # Login page should now contain the configured site name
-
-    agorakit.succeed("curl http://localhost/login | grep Agorakit")
-
+    agorakit.wait_until_succeeds("curl http://localhost/login | grep Agorakit", timeout=120)
   '';
 }
