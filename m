From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-enterprise: remove incorrect inherited meta.position
Date: Fri, 24 Jul 2026 23:12:30 +0000
Message-ID: <545429.patch.b68f396cd9e3@nixpkgs.nixlore.dev>
In-Reply-To: <545429@nixpkgs.nixlore.dev>
References: <545429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545429/commits/b68f396cd9e343bc8135f592481c5cd9fe718ecd
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fbec0e3db462..8a3216021cbf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7615,9 +7615,13 @@ with pkgs;
   stalwart-webadmin = stalwart_0_15.webadmin;
   stalwart-spam-filter = stalwart_0_15.spam-filter;
 
-  stalwart-enterprise = stalwart_0_15.override {
-    stalwartEnterprise = true;
-  };
+  stalwart-enterprise =
+    (stalwart_0_15.override {
+      stalwartEnterprise = true;
+    })
+    // {
+      meta = lib.removeAttrs (stalwart_0_15.meta or { }) [ "position" ];
+    };
 
   inherit (callPackages ../servers/monitoring/sensu-go { })
     sensu-go-agent
