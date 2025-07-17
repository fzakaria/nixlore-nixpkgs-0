From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qownnotes: 25.6.5 -> 25.7.7
Date: Thu, 17 Jul 2025 13:00:56 +0000
Message-ID: <426096.patch.ad8aaecc3731@nixpkgs.nixlore.dev>
In-Reply-To: <426096@nixpkgs.nixlore.dev>
References: <426096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426096/commits/ad8aaecc3731f01d6cc2c0ccb5f5656014fc049e
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Patrizio Bekerle <patrizio@bekerle.com>
---
 nixos/tests/qownnotes.nix             | 4 +++-
 pkgs/by-name/qo/qownnotes/package.nix | 4 ++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/qownnotes.nix b/nixos/tests/qownnotes.nix
index 3c5de65e5cfc..aafdd080be70 100644
--- a/nixos/tests/qownnotes.nix
+++ b/nixos/tests/qownnotes.nix
@@ -54,7 +54,9 @@
           machine.send_key("ret")
           machine.wait_for_text("Nextcloud")
           machine.send_key("ret")
-          machine.wait_for_text("App metric")
+
+          # OCR can't detect "App metric" anymore, so we will wait for another text
+          machine.wait_for_text("Open network settings")
           machine.send_key("ret")
 
           # Doesn't work for non-root
diff --git a/pkgs/by-name/qo/qownnotes/package.nix b/pkgs/by-name/qo/qownnotes/package.nix
index 8f943ca004ec..1932047a1b0a 100644
--- a/pkgs/by-name/qo/qownnotes/package.nix
+++ b/pkgs/by-name/qo/qownnotes/package.nix
@@ -18,11 +18,11 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "qownnotes";
   appname = "QOwnNotes";
-  version = "25.6.5";
+  version = "25.7.7";
 
   src = fetchurl {
     url = "https://github.com/pbek/QOwnNotes/releases/download/v${finalAttrs.version}/qownnotes-${finalAttrs.version}.tar.xz";
-    hash = "sha256-P53v7Zcx6TtCRyFUTea9tpYTFx6DpXL5R60uH8qcbXk=";
+    hash = "sha256-9ldUIT3pQlkO2YhQ3cF9H6Soe8IU4AGEGNRWg0LA1MQ=";
   };
 
   nativeBuildInputs =
