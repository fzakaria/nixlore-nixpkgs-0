From: "MaxenceG2M" <maxence@gdemontauzan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocenaudio: 3.15.3 -> 3.17.1
Date: Wed, 04 Feb 2026 00:22:48 +0000
Message-ID: <486768.patch.29ff854c3ea4@nixpkgs.nixlore.dev>
In-Reply-To: <486768@nixpkgs.nixlore.dev>
References: <486768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486768/commits/29ff854c3ea4d30cf2e4cdb071d0215219cb80d5
X-GitHub-Login: MaxenceG2M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocenaudio/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/ocenaudio/package.nix b/pkgs/by-name/oc/ocenaudio/package.nix
index a23717687f7f..dec0a40edcce 100644
--- a/pkgs/by-name/oc/ocenaudio/package.nix
+++ b/pkgs/by-name/oc/ocenaudio/package.nix
@@ -14,14 +14,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ocenaudio";
-  version = "3.15.3";
+  version = "3.17.1";
 
   src = fetchurl {
     name = "ocenaudio.deb";
     url = "https://www.ocenaudio.com/downloads/index.php/ocenaudio_debian12.deb?version=v${finalAttrs.version}";
-    hash = "sha256-Nc4G+p6KLlID59kVYmlU+UE7vIPYeTqQeCEv9hrJnh0=";
+    hash = "sha256-PkIMw8h0LenAM+zmOM30YpOlpaAMbpsH6djMLHgkZOA=";
   };
 
+  autoPatchelfIgnoreMissingDeps = [
+    "libqtocenai.so.3.15"
+    "libqtocencore.so.3.15"
+  ];
+
   nativeBuildInputs = [
     autoPatchelfHook
     qt6.wrapQtAppsHook
