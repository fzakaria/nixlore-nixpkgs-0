From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prismlauncher{,-unwrapped}: add missing licenses
Date: Wed, 19 Nov 2025 18:47:44 +0000
Message-ID: <463257.patch.23663b83da43@nixpkgs.nixlore.dev>
In-Reply-To: <463257@nixpkgs.nixlore.dev>
References: <463257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463257/commits/23663b83da432409d789ab2f655b40f7035d0a3e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did not specify MultiMC's original ASL20 license, or the cc-by-sa 4.0
license for the assets.
---
 .../pr/prismlauncher-unwrapped/package.nix    | 28 ++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
index c7c579ad6f35..3343141954ab 100644
--- a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
+++ b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
@@ -109,7 +109,33 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://prismlauncher.org/";
     changelog = "https://github.com/PrismLauncher/PrismLauncher/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.gpl3Only;
+    # License list sources:
+    # https://github.com/PrismLauncher/PrismLauncher/tree/develop/libraries
+    # https://github.com/PrismLauncher/PrismLauncher/blob/develop/COPYING.md
+    license = with lib.licenses; [
+      # Prism Launcher's license
+      gpl3Only
+      # Original MultiMC license
+      asl20
+      # Prism Launcher assets
+      cc-by-sa-40
+      # LibNBT++, Oxygen Icons
+      lgpl3Plus
+      # rainbow
+      lgpl2Plus
+      # qdcss
+      lgpl3Only
+      # Material Design Icons
+      ofl
+      # lionshead
+      mit
+      # LocalPeer
+      bsd3
+      # Batch Icons
+      batchLicense
+      # murmur2
+      publicDomain
+    ];
     maintainers = with lib.maintainers; [
       minion3665
       Scrumplex
