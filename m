From: =?utf-8?q?Adomas_Jatu=C5=BEis?= <adomixaszvers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soapui: enable Java FX
Date: Sun, 09 Aug 2026 16:59:01 +0000
Message-ID: <550850.patch.8af286007f52@nixpkgs.nixlore.dev>
In-Reply-To: <550850@nixpkgs.nixlore.dev>
References: <550850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550850/commits/8af286007f529451fca3ee0fede94f68dc981f0e
X-GitHub-Login: adomixaszvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapui/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/soapui/package.nix b/pkgs/by-name/so/soapui/package.nix
index 8bd17651b58a..9f0011a87b30 100644
--- a/pkgs/by-name/so/soapui/package.nix
+++ b/pkgs/by-name/so/soapui/package.nix
@@ -3,10 +3,18 @@
   lib,
   stdenv,
   writeText,
-  jdk,
+  openjdk21,
+  openjfx21,
   makeWrapper,
   nixosTests,
 }:
+let
+  openjfx_jdk = openjfx21.override { withWebKit = true; };
+  jdk = openjdk21.override {
+    enableJavaFX = true;
+    inherit openjfx_jdk;
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "soapui";
   version = "5.9.1";
