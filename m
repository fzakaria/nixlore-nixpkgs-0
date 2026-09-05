From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxml2: 2.15.3 -> 2.15.4
Date: Sat, 05 Sep 2026 04:35:50 +0000
Message-ID: <560105.patch.cf5f48fe710e@nixpkgs.nixlore.dev>
In-Reply-To: <560105@nixpkgs.nixlore.dev>
References: <560105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560105/commits/cf5f48fe710e1aee8cd5f044f7e2c126092d06cf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.gnome.org/GNOME/libxml2/-/blob/v2.15.4/NEWS
diff: https://gitlab.gnome.org/GNOME/libxml2/-/compare/v2.15.3...v2.15.4
(cherry picked from commit 5d6dec71ecb1b390cd924906a8494157cf3b01aa)
---
 pkgs/development/libraries/libxml2/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index b19728125580..96b6611a298e 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -53,21 +53,14 @@ let
       };
     };
     libxml2 = callPackage ./common.nix {
-      version = "2.15.3";
+      version = "2.15.4";
       src = fetchFromGitLab {
         domain = "gitlab.gnome.org";
         owner = "GNOME";
         repo = "libxml2";
         tag = "v${packages.libxml2.version}";
-        hash = "sha256-fDntZDyITs223by8n7ueOXiO7yyzshtANoWbY0+yeqo=";
+        hash = "sha256-NHk5HIGBRmWwRbX2JMBmMDiIDdee2atZEfhz3QTgcOo=";
       };
-      extraPatches = [
-        (fetchpatch {
-          name = "CVE-2026-11979.patch";
-          url = "https://gitlab.gnome.org/GNOME/libxml2/-/commit/c2e233fc1b341685fc99621b2768b503f777a72e.patch";
-          hash = "sha256-s7hnAW7r4fbb95WnFHhUMZbMJzTynV7umKIqc7Kdp/Q=";
-        })
-      ];
       extraMeta = {
         maintainers = with lib.maintainers; [
           jtojnar
