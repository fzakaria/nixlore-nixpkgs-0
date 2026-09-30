From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/28] opensmtpd: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:23 +0000
Message-ID: <568700.patch.f70171ecce7e@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/f70171ecce7e63974852954b69e26a1280882e1b
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensmtpd/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/op/opensmtpd/package.nix b/pkgs/by-name/op/opensmtpd/package.nix
index 6bb0ea028df0..400d7f4d9e49 100644
--- a/pkgs/by-name/op/opensmtpd/package.nix
+++ b/pkgs/by-name/op/opensmtpd/package.nix
@@ -93,6 +93,12 @@ stdenv.mkDerivation (finalAttrs: {
       obadz
       vifino
     ];
+    identifiers.cpeParts = {
+      vendor = "openbsd";
+      product = "opensmtpd";
+      inherit (finalAttrs) version;
+      update = "*";
+    };
   };
   passthru.tests = {
     basic-functionality-and-dovecot-interaction = nixosTests.opensmtpd;
