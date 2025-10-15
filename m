From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] linuxPackages_latest.bcachefs: update for 6.18
Date: Wed, 15 Oct 2025 17:00:02 +0000
Message-ID: <452314.patch.80776b6dc9d0@nixpkgs.nixlore.dev>
In-Reply-To: <452314@nixpkgs.nixlore.dev>
References: <452314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452314/commits/80776b6dc9d0259e81a3cfded28afaf1d84ce292
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/koverstreet/bcachefs-tools/commit/456f73c36e0776f8da9ded8f0977fbce417beca0
Tools is now compatible with Kernel version 6.18
---
 pkgs/by-name/bc/bcachefs-tools/kernel-module.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
index e2eab3c2b944..b9b4667a4d99 100644
--- a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
@@ -38,11 +38,12 @@ stdenv.mkDerivation {
 
     inherit (bcachefs-tools.meta)
       homepage
+      downloadPage
       license
       maintainers
       platforms
       ;
 
-    broken = !(lib.versionAtLeast kernel.version "6.16" && lib.versionOlder kernel.version "6.18");
+    broken = !(lib.versionAtLeast kernel.version "6.16" && lib.versionOlder kernel.version "6.19");
   };
 }
