From: "wt" <wt@qkzy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] qingjian: fix option doc build (no config interpolation in descriptions)
Date: Wed, 07 Oct 2026 05:45:25 +0000
Message-ID: <571185.patch.15a521db3619@nixpkgs.nixlore.dev>
In-Reply-To: <571185@nixpkgs.nixlore.dev>
References: <571185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571185/commits/15a521db3619590d17cc1e141797b85317711c8c
X-GitHub-Login: Aozora-Wings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dataDir description interpolated ${cfg.dataPackage}, which forces
evaluation of config.services during the sandboxed option-doc build.
Describe the default in words instead.
---
 nixos/modules/i18n/input-method/qingjian.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/i18n/input-method/qingjian.nix b/nixos/modules/i18n/input-method/qingjian.nix
index 06b291d7cabe..8ec3e234d1bd 100644
--- a/nixos/modules/i18n/input-method/qingjian.nix
+++ b/nixos/modules/i18n/input-method/qingjian.nix
@@ -69,8 +69,8 @@ in
         Optional custom resource root (a directory with data/generated,
         data/models/hanzhang-*, assets, ... as expected by the official layout).
         Defaults to null, in which case QINGJIAN_RESOURCES points at
-        ${cfg.dataPackage}/share/qingjian/resources. Setting this overrides the
-        data package.
+        `share/qingjian/resources` inside the selected data package (see
+        `dataPackage`). Setting this overrides the data package.
       '';
     };
 
