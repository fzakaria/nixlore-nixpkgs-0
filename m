From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hamrs: remove x86_64-darwin
Date: Mon, 29 Jun 2026 02:56:04 +0000
Message-ID: <536516.patch.43b49ca9888a@nixpkgs.nixlore.dev>
In-Reply-To: <536516@nixpkgs.nixlore.dev>
References: <536516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536516/commits/43b49ca9888a8b050968da1b531a3a105591473e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ha/hamrs/darwin.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ha/hamrs/darwin.nix b/pkgs/by-name/ha/hamrs/darwin.nix
index fd8f413ba6d8..69e1c40da6fd 100644
--- a/pkgs/by-name/ha/hamrs/darwin.nix
+++ b/pkgs/by-name/ha/hamrs/darwin.nix
@@ -12,19 +12,12 @@
 stdenvNoCC.mkDerivation (finalAttrs: {
   inherit pname version;
 
-  src =
-    if stdenvNoCC.hostPlatform.isAarch64 then
-      (fetchurl {
-        url = "https://hamrs-releases.s3.us-east-2.amazonaws.com/${finalAttrs.version}/HAMRS-${finalAttrs.version}.dmg";
-        hash = "sha256-IQ7r2OLwJW4auiNDddzZ99jXxrtPw3uYoGIUEHU1gtc=";
-      })
-    else
-      (fetchurl {
-        url = "https://hamrs-releases.s3.us-east-2.amazonaws.com/${finalAttrs.version}/HAMRS-${finalAttrs.version}-intel.dmg";
-        hash = "sha256-bgWeIARE3gO5FA9MqidfXo1Wdn5wDUa/RNzZBxSKloM=";
-      });
-
-  nativeBuildInputs = if stdenvNoCC.hostPlatform.isAarch64 then [ _7zz ] else [ undmg ];
+  src = fetchurl {
+    url = "https://hamrs-releases.s3.us-east-2.amazonaws.com/${finalAttrs.version}/HAMRS-${finalAttrs.version}.dmg";
+    hash = "sha256-IQ7r2OLwJW4auiNDddzZ99jXxrtPw3uYoGIUEHU1gtc=";
+  };
+
+  nativeBuildInputs = [ _7zz ];
 
   sourceRoot = ".";
 
