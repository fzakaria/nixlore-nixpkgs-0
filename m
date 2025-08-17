From: =?utf-8?q?Dr=C3=A5f=C3=B8lin?= <derg@drafolin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] neolight: init at 1.4.0
Date: Sun, 17 Aug 2025 02:10:38 +0000
Message-ID: <434361.patch.a3eddc57a20e@nixpkgs.nixlore.dev>
In-Reply-To: <434361@nixpkgs.nixlore.dev>
References: <434361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434361/commits/a3eddc57a20e6b8e2ed6f4bc74f824f684a4e11f
X-GitHub-Login: drafolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neolight/package.nix | 100 +++++++++++++++++++++++++++
 1 file changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/ne/neolight/package.nix

diff --git a/pkgs/by-name/ne/neolight/package.nix b/pkgs/by-name/ne/neolight/package.nix
new file mode 100644
index 000000000000..3c7640259273
--- /dev/null
+++ b/pkgs/by-name/ne/neolight/package.nix
@@ -0,0 +1,100 @@
+{
+  xkeyboard_config,
+  ed,
+  fetchFromGitHub,
+  lib,
+}:
+xkeyboard_config.overrideAttrs (old: {
+  neolightSrc = fetchFromGitHub {
+    owner = "mihi314";
+    repo = "neolight";
+    tag = "v1.4.0";
+    hash = "sha256-m1beegjPPiyQpmiqp5NvCCjBvpebH79A0R7PNjc0Xd8=";
+  };
+
+  postInstall = ''
+    cd $out/share/X11/xkb
+    cp $neolightSrc/linux/neolight_symbols symbols/neolight
+    cp $neolightSrc/linux/neolight_types types/neolight
+
+    ${ed}/bin/ed -v rules/evdev.xml <<EOF
+    /<layoutList>/
+    a
+    <!-- BEGIN neolight -->
+        <layout>
+          <configItem>
+            <name>neolight</name>
+            <shortDescription>de</shortDescription>
+            <description>German (Neolight)</description>
+            <countryList>
+              <iso3166Id>DE</iso3166Id>
+            </countryList>
+            <languageList>
+              <iso639Id>deu</iso639Id>
+            </languageList>
+          </configItem>
+          <variantList>
+            <variant>
+              <configItem>
+                <name>de_escape_keys</name>
+                <description>German (Neolight + escape keys)</description>
+              </configItem>
+            </variant>
+          </variantList>
+        </layout>
+    <!-- END neolight -->
+    .
+    /<optionList>/
+    a
+    <!-- BEGIN neolight -->
+        <group allowMultipleSelection="false">
+          <configItem>
+            <name>neolight</name>
+            <description>Neolight</description>
+          </configItem>
+          <option>
+            <configItem>
+              <name>neolight</name>
+              <description>Add the neolight layers to the first layout</description>
+            </configItem>
+          </option>
+          <option>
+            <configItem>
+              <name>neolight:escape_keys</name>
+              <description>Add the neolight layers and additional escape keys to the first layout</description>
+            </configItem>
+          </option>
+        </group>
+    <!-- END neolight -->
+    .
+    w
+    EOF
+
+    ${ed}/bin/ed -v types/complete <<EOF
+    /};/
+    i
+    include "neolight"
+    .
+    w
+    EOF
+
+    ${ed}/bin/ed -v rules/evdev <<EOF
+    a
+    // BEGIN NEOLIGHT
+    ! option   = symbols
+      neolight = +neolight(layers)
+      neolight:escape_keys = +neolight(layers)+neolight(escape_keys)
+      neolight:jp = +neolight(jp)
+    // END NEOLIGHT
+    .
+    w
+    EOF
+  '';
+
+  meta = {
+    maintainers = with lib.maintainers; [ drafolin ];
+    homepage = "https://github.com/mihi314/neolight";
+    description = "Neolight is a fork of the XKB layout for programming based on Neo";
+    license = lib.licenses.gpl3Plus;
+  };
+})
