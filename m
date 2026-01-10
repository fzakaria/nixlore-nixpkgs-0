From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud31.packages.apps.recognize: 9.0.7 -> 9.0.9, 10.0.4 -> 10.0.7
Date: Sat, 10 Jan 2026 20:17:23 +0000
Message-ID: <478798.patch.68c19f058f96@nixpkgs.nixlore.dev>
In-Reply-To: <478798@nixpkgs.nixlore.dev>
References: <478798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478798/commits/68c19f058f963777261806e68af557b9c601749e
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use nodejs 22 as tfjs-node seems to require it.
---
 .../servers/nextcloud/packages/apps/recognize.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index d4137aa14d23..93a5db0a52cd 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -2,7 +2,7 @@
   stdenv,
   fetchurl,
   lib,
-  nodejs,
+  nodejs_22,
   node-pre-gyp,
   node-gyp,
   python3,
@@ -15,16 +15,17 @@
   ncVersion,
 }:
 let
+  nodejs = nodejs_22;
   latestVersionForNc = {
     "31" = {
-      version = "9.0.7";
-      appHash = "sha256-7EK4QIM9/Qbku2cTOmMcz6ywqKT9l2Ot1DYsdAXOo2E=";
-      modelHash = "sha256-h3tYtnQUcuFbWAuiKsN2wiFSbbRy/7eNO992MtGrzkc=";
+      version = "9.0.9";
+      appHash = "sha256-JyxECdAjg+f62hccPUuQ7dFknzETs/JvTB6y5hkbH1M=";
+      modelHash = "sha256-xqCYMJYCk1fZ9ZnIW+hmB0AWrn9APNdu1hk6id6MQQY=";
     };
     "32" = {
-      version = "10.0.4";
-      appHash = "sha256-/RHnnvGJMcxe4EuceYc20xh3qkYy1ZzGsyvp0h03eLk=";
-      modelHash = "sha256-AJzVVdZrQs1US1JokW5VokL/uTsK7WiKmuZhw7WeRnU=";
+      version = "10.0.7";
+      appHash = "sha256-quuH9ZNQhvlJ6SsFeboVIrMtF9K6ckpQkXb9OXDvFm8=";
+      modelHash = "sha256-Q862f4mNWE6V4ZUpfNFZrs4kwRF/29uETCroyie0+zA=";
     };
   };
   currentVersionInfo =
