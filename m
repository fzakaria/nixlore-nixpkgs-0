From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] vmTools: add Oracle Linux 10 (x86_64) disk image
Date: Wed, 07 Oct 2026 23:44:07 +0000
Message-ID: <571542.patch.6bc03fa8f954@nixpkgs.nixlore.dev>
In-Reply-To: <571542@nixpkgs.nixlore.dev>
References: <571542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571542/commits/6bc03fa8f954544b864cf7580a69c98bc79f278e
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 doc/build-helpers/special/vm-tools.section.md |  1 +
 pkgs/build-support/vm/default.nix             | 28 +++++++++++++++++++
 pkgs/build-support/vm/test.nix                |  1 +
 3 files changed, 30 insertions(+)

diff --git a/doc/build-helpers/special/vm-tools.section.md b/doc/build-helpers/special/vm-tools.section.md
index ab46d3240798..a90e94c29daa 100644
--- a/doc/build-helpers/special/vm-tools.section.md
+++ b/doc/build-helpers/special/vm-tools.section.md
@@ -120,6 +120,7 @@ A set of functions that build a predefined set of minimal Linux distributions im
   * `alma10x86_64`
 * Oracle Linux
   * `oracle9x86_64`
+  * `oracle10x86_64`
 * Amazon Linux
   * `amazon2023x86_64`
 * Ubuntu
diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 0a33b404cf37..ac88562164b1 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1226,6 +1226,34 @@ let
       unifiedSystemDir = true;
     };
 
+    # See the comment on oracle9x86_64 about rolling URLs.
+    oracle10x86_64 = {
+      name = "oracle-10-x86_64";
+      fullName = "Oracle Linux 10 (x86_64)";
+      packagesLists = [
+        (fetchurl {
+          url = "https://yum.oracle.com/repo/OracleLinux/OL10/baseos/latest/x86_64/repodata/fb0f0eab3d33d53d26d28f012b800cabbac3fdd3b2921a30504213f62ce17db9-primary.xml.gz";
+          hash = "sha256-+w8Oqz0z1T0m0o8BK4AMq7rD/dOykhowUEIT9izhfbk=";
+        })
+        (fetchurl {
+          url = "https://yum.oracle.com/repo/OracleLinux/OL10/appstream/x86_64/repodata/fe3a1915c11263cd8029cd310b0ff96d9aca7c5fb9dc9e15423f259dde2e79d4-primary.xml.gz";
+          hash = "sha256-/joZFcESY82AKc0xCw/5bZrKfF+53J4VQj8lnd4uedQ=";
+        })
+      ];
+      urlPrefixes = [
+        "https://yum.oracle.com/repo/OracleLinux/OL10/baseos/latest/x86_64"
+        "https://yum.oracle.com/repo/OracleLinux/OL10/appstream/x86_64"
+      ];
+      archs = [
+        "noarch"
+        "x86_64"
+      ];
+      packages = commonOraclePackages ++ [
+        "annobin-plugin-gcc"
+      ];
+      unifiedSystemDir = true;
+    };
+
     # Amazon Linux 2023 uses GUID-based URLs that don't allow directory listing.
     # To update: The GUID corresponds to a specific AL2023 release version. You can find the
     # current GUID by either:
diff --git a/pkgs/build-support/vm/test.nix b/pkgs/build-support/vm/test.nix
index 2b0690735a95..97152d402585 100644
--- a/pkgs/build-support/vm/test.nix
+++ b/pkgs/build-support/vm/test.nix
@@ -72,6 +72,7 @@ in
   testAlma9Image = makeImageTestScript diskImages.alma9x86_64;
   testAlma10Image = makeImageTestScript diskImages.alma10x86_64;
   testOracle9Image = makeImageTestScript diskImages.oracle9x86_64;
+  testOracle10Image = makeImageTestScript diskImages.oracle10x86_64;
   testAmazon2023Image = makeImageTestScript diskImages.amazon2023x86_64;
 
   # Debian-based distros
