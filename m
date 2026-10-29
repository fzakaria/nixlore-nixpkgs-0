From: "Kyle Hendricks" <kyle-github@mail.hendricks.nu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.gasket: fix build with kernel >= 7.1
Date: Thu, 29 Oct 2026 01:14:54 +0000
Message-ID: <580334.patch.1615951ca836@nixpkgs.nixlore.dev>
In-Reply-To: <580334@nixpkgs.nixlore.dev>
References: <580334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580334/commits/1615951ca8364f0f69337fba604f7db2a25562f6
X-GitHub-Login: kylehendricks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux 7.1 removed zap_vma_ptes(); pull in the fix from gasket-dkms that
switches to zap_special_vma_range() on 7.1+.

Fixes #535359

Assisted-by: Claude Code:claude-opus-5-5
---
 pkgs/os-specific/linux/gasket/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/gasket/default.nix b/pkgs/os-specific/linux/gasket/default.nix
index 223fc0e9376b..be2e895612d8 100644
--- a/pkgs/os-specific/linux/gasket/default.nix
+++ b/pkgs/os-specific/linux/gasket/default.nix
@@ -33,6 +33,13 @@ stdenv.mkDerivation {
       url = "https://github.com/google/gasket-driver/commit/6fbf8f8f8bcbc0ac9c9bef7a56f495a2c9872652.patch";
       hash = "sha256-roCo0/ETWuDVtZfbpFbrmy/icNI12A/ozOGQNLTtBUs=";
     })
+    (fetchpatch2 {
+      # https://github.com/NixOS/nixpkgs/issues/535359
+      # zap_vma_ptes() was replaced by zap_special_vma_range() in Linux 7.1
+      name = "linux-7.1-compat.patch";
+      url = "https://github.com/KyleGospo/gasket-dkms/commit/56597d14586ceebe479d43d71a462710bb4bd1ba.patch";
+      hash = "sha256-DlZrkcMFJgK98GKj9xy9j4QDWq9S46oPOHkWsBXswfQ=";
+    })
   ];
 
   postPatch = ''
