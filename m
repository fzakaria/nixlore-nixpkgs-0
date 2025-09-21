From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/installer: Fix clevisZfsParentDatasetFallback with systemd stage 1
Date: Sun, 21 Sep 2025 06:21:48 +0000
Message-ID: <444868.patch.81e3c0ed30d4@nixpkgs.nixlore.dev>
In-Reply-To: <444868@nixpkgs.nixlore.dev>
References: <444868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444868/commits/81e3c0ed30d4810dd7b9372cfbbd7a0746ca9390
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index efc63412d5f7..313f0219f604 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -1096,7 +1096,7 @@ let
           ${
             if systemdStage1 then
               ''
-                target.wait_for_text("Enter key for rpool/root")
+                target.wait_for_text("Enter key for rpool${optionalString (!parentDataset) "/root"}")
               ''
             else
               ''
