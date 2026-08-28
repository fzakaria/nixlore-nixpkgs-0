From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-lts: backport 7.4 security fixes
Date: Fri, 28 Aug 2026 01:01:34 +0000
Message-ID: <557211.patch.2b87b353af75@nixpkgs.nixlore.dev>
In-Reply-To: <557211@nixpkgs.nixlore.dev>
References: <557211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557211/commits/2b87b353af75331589a46a59686dfc7d0cb191c7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sourced from:
- https://github.com/lxc/incus/pull/3916

advisories:
- https://github.com/lxc/incus/security/advisories/GHSA-9pqw-c7m4-xvg7 (Moderate)
- https://github.com/lxc/incus/security/advisories/GHSA-c6wx-8679-hpr9 (Moderate)

(cherry picked from commit aab3bb3eb19d102014960c28476da3b0790b4eb8)
---
 pkgs/by-name/in/incus/lts.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/in/incus/lts.nix b/pkgs/by-name/in/incus/lts.nix
index dbfeb2cec332..a0185fba0496 100644
--- a/pkgs/by-name/in/incus/lts.nix
+++ b/pkgs/by-name/in/incus/lts.nix
@@ -101,6 +101,16 @@ import ./generic.nix {
       url = "https://raw.githubusercontent.com/zabbly/incus/8834ea357ab4f0fd546077fa7630bd75762a485d/patches/incus-0002-incusd-project-Enforce-isolated-restriction-when-idm.patch?full_index=1";
       hash = "sha256-KIrSDgD4AI5F72YySAlPosBEQTZEfSQmkrSn3VUVtLs=";
     })
+    # incusd/images: Check access before reusing cross-project image
+    (fetchpatch2 {
+      url = "https://github.com/lxc/incus/commit/83682ab16af5777b2a5650bb7c9878d57d0187f9.patch?full_index=1";
+      hash = "sha256-Tz7e1/kHF5uhuTWJWeV74trhTkx8hLjfKuOCM1hpmXo=";
+    })
+    # client/images: Prevent path traversal in downloaded image name
+    (fetchpatch2 {
+      url = "https://github.com/lxc/incus/commit/9e188e31e43c21fa8f2a4cac265aa246d4c947f2.patch?full_index=1";
+      hash = "sha256-KFYKB9PJK/U4/jSe3rmMeR9FWevvvi47BRy055Zj8Io=";
+    })
 
   ];
   lts = true;
