From: "aoli-al" <aoli.al@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.jdk: don't inherit version string from base JDK
Date: Tue, 21 Jul 2026 23:25:32 +0000
Message-ID: <544368.patch.3ef65113c3cf@nixpkgs.nixlore.dev>
In-Reply-To: <544368@nixpkgs.nixlore.dev>
References: <544368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544368/commits/3ef65113c3cfaabc53f8fe5dfe0b4af31702aa1d
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jetbrains-jdk/common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/jetbrains-jdk/common.nix b/pkgs/development/compilers/jetbrains-jdk/common.nix
index 4a685776d46a..8dc0fc997609 100644
--- a/pkgs/development/compilers/jetbrains-jdk/common.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/common.nix
@@ -102,6 +102,10 @@ jdk.overrideAttrs (oldAttrs: {
         --host=*)
           # intentionally omit flag
           ;;
+        --with-version-string=*)
+          # The base JDK pins its own upstream version, which may differ from the
+          # JBR sources; let configure read the version from version-numbers.conf
+          ;;
         ${lib.optionalString (vendorVersionString != null) ''
           --with-vendor-version-string=*)
             # Replace the flag from the JDK to include that it is JBR and the package version, so it passes the installation tests
