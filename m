From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fusioninventory-agent: rename from fusionInventory
Date: Sun, 08 Feb 2026 12:01:15 +0000
Message-ID: <488298.patch.b67dbb38987f@nixpkgs.nixlore.dev>
In-Reply-To: <488298@nixpkgs.nixlore.dev>
References: <488298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488298/commits/b67dbb38987fb595fa9bb4911f08dd778f2242be
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream repo name is fusioninventory-agent
---
 .../services/monitoring/fusion-inventory.nix  |   2 +-
 pkgs/by-name/fu/fusionInventory/package.nix   | 105 ------------------
 .../fu/fusioninventory-agent/package.nix      | 105 ++++++++++++++++++
 pkgs/top-level/aliases.nix                    |   1 +
 4 files changed, 107 insertions(+), 106 deletions(-)
 delete mode 100644 pkgs/by-name/fu/fusionInventory/package.nix
 create mode 100644 pkgs/by-name/fu/fusioninventory-agent/package.nix

diff --git a/nixos/modules/services/monitoring/fusion-inventory.nix b/nixos/modules/services/monitoring/fusion-inventory.nix
index 1358b3cc0ee3..70331b5a4367 100644
--- a/nixos/modules/services/monitoring/fusion-inventory.nix
+++ b/nixos/modules/services/monitoring/fusion-inventory.nix
@@ -58,7 +58,7 @@ in
       wantedBy = [ "multi-user.target" ];
 
       serviceConfig = {
-        ExecStart = "${pkgs.fusionInventory}/bin/fusioninventory-agent --conf-file=${configFile} --daemon --no-fork";
+        ExecStart = "${pkgs.fusioninventory-agent}/bin/fusioninventory-agent --conf-file=${configFile} --daemon --no-fork";
       };
     };
   };
diff --git a/pkgs/by-name/fu/fusionInventory/package.nix b/pkgs/by-name/fu/fusionInventory/package.nix
deleted file mode 100644
index 96a454ec3953..000000000000
--- a/pkgs/by-name/fu/fusionInventory/package.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  perlPackages,
-  nix,
-  dmidecode,
-  pciutils,
-  usbutils,
-  iproute2,
-  net-tools,
-  fetchFromGitHub,
-  makeWrapper,
-}:
-
-perlPackages.buildPerlPackage rec {
-  pname = "FusionInventory-Agent";
-  version = "2.6";
-
-  src = fetchFromGitHub {
-    owner = "fusioninventory";
-    repo = "fusioninventory-agent";
-    rev = version;
-    sha256 = "1hbp5a9m03n6a80xc8z640zs71qhqk4ifafr6fp0vvzzvq097ip2";
-  };
-
-  postPatch = ''
-
-    patchShebangs bin
-
-    substituteInPlace "lib/FusionInventory/Agent/Tools/Linux.pm" \
-      --replace /sbin/ip ${iproute2}/sbin/ip
-    substituteInPlace "lib/FusionInventory/Agent/Task/Inventory/Linux/Networks.pm" \
-      --replace /sbin/ip ${iproute2}/sbin/ip
-  '';
-
-  buildTools = [ ];
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = (
-    with perlPackages;
-    [
-      CGI
-      DataStructureUtil
-      FileCopyRecursive
-      HTTPProxy
-      HTTPServerSimple
-      HTTPServerSimpleAuthen
-      IOCapture
-      IOSocketSSL
-      IPCRun
-      JSON
-      LWPProtocolHttps
-      ModuleInstall
-      NetSNMP
-      TestCompile
-      TestDeep
-      TestException
-      TestMockModule
-      TestMockObject
-      TestNoWarnings
-    ]
-  );
-  propagatedBuildInputs = with perlPackages; [
-    FileWhich
-    LWP
-    NetIP
-    TextTemplate
-    UNIVERSALrequire
-    XMLTreePP
-  ];
-
-  # Test fails due to "Argument list too long"
-  doCheck = false;
-
-  installPhase = ''
-    mkdir -p $out
-
-    cp -r bin $out
-    cp -r lib $out
-    cp -r share $out
-
-    for cur in $out/bin/*; do
-      if [ -x "$cur" ]; then
-        sed -e "s|./lib|$out/lib|" -i "$cur"
-        wrapProgram "$cur" --prefix PATH : ${
-          lib.makeBinPath [
-            nix
-            dmidecode
-            pciutils
-            usbutils
-            net-tools
-            iproute2
-          ]
-        }
-      fi
-    done
-  '';
-
-  outputs = [ "out" ];
-
-  meta = {
-    homepage = "https://www.fusioninventory.org";
-    description = "FusionInventory unified Agent for UNIX, Linux, Windows and MacOSX";
-    license = lib.licenses.gpl2Only;
-    maintainers = [ lib.maintainers.phile314 ];
-  };
-}
diff --git a/pkgs/by-name/fu/fusioninventory-agent/package.nix b/pkgs/by-name/fu/fusioninventory-agent/package.nix
new file mode 100644
index 000000000000..57c6ffc5d652
--- /dev/null
+++ b/pkgs/by-name/fu/fusioninventory-agent/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  perlPackages,
+  nix,
+  dmidecode,
+  pciutils,
+  usbutils,
+  iproute2,
+  net-tools,
+  fetchFromGitHub,
+  makeWrapper,
+}:
+
+perlPackages.buildPerlPackage rec {
+  pname = "fusioninventory-agent";
+  version = "2.6";
+
+  src = fetchFromGitHub {
+    owner = "fusioninventory";
+    repo = "fusioninventory-agent";
+    rev = version;
+    sha256 = "1hbp5a9m03n6a80xc8z640zs71qhqk4ifafr6fp0vvzzvq097ip2";
+  };
+
+  postPatch = ''
+
+    patchShebangs bin
+
+    substituteInPlace "lib/FusionInventory/Agent/Tools/Linux.pm" \
+      --replace /sbin/ip ${iproute2}/sbin/ip
+    substituteInPlace "lib/FusionInventory/Agent/Task/Inventory/Linux/Networks.pm" \
+      --replace /sbin/ip ${iproute2}/sbin/ip
+  '';
+
+  buildTools = [ ];
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = (
+    with perlPackages;
+    [
+      CGI
+      DataStructureUtil
+      FileCopyRecursive
+      HTTPProxy
+      HTTPServerSimple
+      HTTPServerSimpleAuthen
+      IOCapture
+      IOSocketSSL
+      IPCRun
+      JSON
+      LWPProtocolHttps
+      ModuleInstall
+      NetSNMP
+      TestCompile
+      TestDeep
+      TestException
+      TestMockModule
+      TestMockObject
+      TestNoWarnings
+    ]
+  );
+  propagatedBuildInputs = with perlPackages; [
+    FileWhich
+    LWP
+    NetIP
+    TextTemplate
+    UNIVERSALrequire
+    XMLTreePP
+  ];
+
+  # Test fails due to "Argument list too long"
+  doCheck = false;
+
+  installPhase = ''
+    mkdir -p $out
+
+    cp -r bin $out
+    cp -r lib $out
+    cp -r share $out
+
+    for cur in $out/bin/*; do
+      if [ -x "$cur" ]; then
+        sed -e "s|./lib|$out/lib|" -i "$cur"
+        wrapProgram "$cur" --prefix PATH : ${
+          lib.makeBinPath [
+            nix
+            dmidecode
+            pciutils
+            usbutils
+            net-tools
+            iproute2
+          ]
+        }
+      fi
+    done
+  '';
+
+  outputs = [ "out" ];
+
+  meta = {
+    homepage = "https://www.fusioninventory.org";
+    description = "FusionInventory unified Agent for UNIX, Linux, Windows and MacOSX";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.phile314 ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..6fe8de3291ea 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -724,6 +724,7 @@ mapAliases {
   freerdpUnstable = throw "'freerdpUnstable' has been renamed to/replaced by 'freerdp'"; # Converted to throw 2025-10-27
   frugal = throw "'frugal' was removed because upstream has been pulled"; # Added 2025-12-20
   fusee-launcher = throw "'fusee-launcher' was removed as upstream removed the original source repository fearing legal repercussions"; # Added 2025-07-05
+  fusionInventory = warnAlias "'fusionInventory' has been renamed to 'fusioninventory-agent'" fusioninventory-agent; # Added 2026-02-08
   futuresql = throw "'futuresql' has been renamed to/replaced by 'libsForQt5.futuresql'"; # Converted to throw 2025-10-27
   fx_cast_bridge = throw "'fx_cast_bridge' has been renamed to/replaced by 'fx-cast-bridge'"; # Converted to throw 2025-10-27
   fzf-zsh = throw "'fzf-zsh' has been removed because it was superseed by its builtin equivalent and archived upstream."; # Added 2026-01-17
