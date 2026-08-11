From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/verity-store: fix
Date: Tue, 11 Aug 2026 18:54:03 +0000
Message-ID: <551579.patch.06cedd78e574@nixpkgs.nixlore.dev>
In-Reply-To: <551579@nixpkgs.nixlore.dev>
References: <551579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551579/commits/06cedd78e574e672acfaa812fe9a9b86fbe1fcf9
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 868dff10b16e934dab7a2a388868a32d7a09851e the IMAGE_VERSION field
is not set in /etc/os-release anymore if its null.
---
 nixos/tests/appliance-repart-image-verity-store.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/appliance-repart-image-verity-store.nix b/nixos/tests/appliance-repart-image-verity-store.nix
index f5938bdc8424..c892b9eeda04 100644
--- a/nixos/tests/appliance-repart-image-verity-store.nix
+++ b/nixos/tests/appliance-repart-image-verity-store.nix
@@ -123,6 +123,6 @@
       without_version.wait_for_unit("default.target")
       run_verity_tests(without_version)
       with subtest("Image version is not set"):
-        without_version.succeed('grep IMAGE_VERSION="" /etc/os-release')
+        without_version.fail('grep IMAGE_VERSION /etc/os-release')
     '';
 }
