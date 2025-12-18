From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sc3-plugins: cherry-pick patch to fix build with GCC 15
Date: Thu, 18 Dec 2025 07:13:21 +0000
Message-ID: <471911.patch.af3acb941c2d@nixpkgs.nixlore.dev>
In-Reply-To: <471911@nixpkgs.nixlore.dev>
References: <471911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471911/commits/af3acb941c2d5ef8fcad7979adb6db04f2cd9866
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/supercollider/plugins/sc3-plugins.nix      | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
index a364f7ea032c..b3d5df6ac587 100644
--- a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
+++ b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
@@ -23,6 +23,12 @@ stdenv.mkDerivation rec {
       url = "https://github.com/supercollider/sc3-plugins/commit/3dc56bf7fcc1f2261afc13f96da762b78bcbfa51.patch";
       hash = "sha256-lvXvGunfmjt6i+XPog14IKdnH1Qk8vefxplSDkXXXHU=";
     })
+
+    # Fix build with GCC 15
+    (fetchpatch2 {
+      url = "https://github.com/supercollider/sc3-plugins/commit/deaa55a7204bedf65a2000a463ae87a481bf3eb8.patch";
+      hash = "sha256-d8+4ZmedAwVt/AlU/YKqQF+80shEa8DiPnvMwJtW/RM=";
+    })
   ];
 
   strictDeps = true;
