From: "OriOnChip" <ori@orione.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/blocky: fix network resolution
Date: Mon, 12 Oct 2026 15:42:50 +0000
Message-ID: <573252.patch.84d8148d902d@nixpkgs.nixlore.dev>
In-Reply-To: <573252@nixpkgs.nixlore.dev>
References: <573252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573252/commits/84d8148d902dd3ef5a2870794399e1682d95f756
X-GitHub-Login: OriOnChip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/blocky.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/blocky.nix b/nixos/modules/services/networking/blocky.nix
index 5bbc17139641..284e6a571093 100644
--- a/nixos/modules/services/networking/blocky.nix
+++ b/nixos/modules/services/networking/blocky.nix
@@ -38,6 +38,9 @@ in
         "network-online.target"
         "nss-lookup.target"
       ];
+      after = [
+        "network-online.target"
+      ];
       before = [
         "nss-lookup.target"
       ];
