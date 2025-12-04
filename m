From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ivpn{,-service}: migrate to by-name
Date: Thu, 04 Dec 2025 23:21:15 +0000
Message-ID: <467943.patch.49a6f76ff4dc@nixpkgs.nixlore.dev>
In-Reply-To: <467943@nixpkgs.nixlore.dev>
References: <467943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467943/commits/49a6f76ff4dc0a5fc230464fd3a67029f661c405
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/ivpn-service/package.nix      | 106 ++++++++++++++++
 .../by-name/iv/ivpn-service/permissions.patch |  27 ++++
 pkgs/by-name/iv/ivpn/package.nix              |  54 ++++++++
 pkgs/tools/networking/ivpn/default.nix        | 118 ------------------
 pkgs/tools/networking/ivpn/permissions.patch  |  27 ----
 pkgs/top-level/all-packages.nix               |   5 -
 6 files changed, 187 insertions(+), 150 deletions(-)
 create mode 100644 pkgs/by-name/iv/ivpn-service/package.nix
 create mode 100644 pkgs/by-name/iv/ivpn-service/permissions.patch
 create mode 100644 pkgs/by-name/iv/ivpn/package.nix
 delete mode 100644 pkgs/tools/networking/ivpn/default.nix
 delete mode 100644 pkgs/tools/networking/ivpn/permissions.patch

diff --git a/pkgs/by-name/iv/ivpn-service/package.nix b/pkgs/by-name/iv/ivpn-service/package.nix
new file mode 100644
index 000000000000..ef53b966ade9
--- /dev/null
+++ b/pkgs/by-name/iv/ivpn-service/package.nix
@@ -0,0 +1,106 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  wirelesstools,
+  makeWrapper,
+  wireguard-tools,
+  openvpn,
+  obfs4,
+  iproute2,
+  dnscrypt-proxy,
+  iptables,
+  gawk,
+  util-linux,
+  nix-update-script,
+}:
+
+let
+  version = "3.15.0";
+in
+buildGoModule rec {
+  pname = "ivpn-service";
+  inherit version;
+
+  buildInputs = [ wirelesstools ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  src = fetchFromGitHub {
+    owner = "ivpn";
+    repo = "desktop-app";
+    tag = "v${version}";
+    hash = "sha256-Y+oW/2WDkH/YydR+xSzEHPdCNKTmmsV4yEsju+OmDYE=";
+  };
+
+  modRoot = "daemon";
+  vendorHash = "sha256-DVKSCcEeE7vI8aOYuEwk22n0wtF7MMDOyAgYoXYadwI=";
+
+  proxyVendor = true; # .c file
+
+  patches = [ ./permissions.patch ];
+
+  postPatch = ''
+    substituteInPlace daemon/service/platform/platform_linux.go \
+      --replace 'openVpnBinaryPath = "/usr/sbin/openvpn"' \
+      'openVpnBinaryPath = "${openvpn}/bin/openvpn"' \
+      --replace 'routeCommand = "/sbin/ip route"' \
+      'routeCommand = "${iproute2}/bin/ip route"'
+
+    substituteInPlace daemon/netinfo/netinfo_linux.go \
+      --replace 'retErr := shell.ExecAndProcessOutput(log, outParse, "", "/sbin/ip", "route")' \
+      'retErr := shell.ExecAndProcessOutput(log, outParse, "", "${iproute2}/bin/ip", "route")'
+
+    substituteInPlace daemon/service/platform/platform_linux_release.go \
+      --replace 'installDir := "/opt/ivpn"' "installDir := \"$out\"" \
+      --replace 'obfsproxyStartScript = path.Join(installDir, "obfsproxy/obfs4proxy")' \
+      'obfsproxyStartScript = "${lib.getExe obfs4}"' \
+      --replace 'wgBinaryPath = path.Join(installDir, "wireguard-tools/wg-quick")' \
+      'wgBinaryPath = "${wireguard-tools}/bin/wg-quick"' \
+      --replace 'wgToolBinaryPath = path.Join(installDir, "wireguard-tools/wg")' \
+      'wgToolBinaryPath = "${wireguard-tools}/bin/wg"' \
+      --replace 'dnscryptproxyBinPath = path.Join(installDir, "dnscrypt-proxy/dnscrypt-proxy")' \
+      'dnscryptproxyBinPath = "${dnscrypt-proxy}/bin/dnscrypt-proxy"'
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/ivpn/desktop-app/daemon/version._version=${version}"
+    "-X github.com/ivpn/desktop-app/daemon/version._time=1970-01-01"
+  ];
+
+  postInstall = ''
+    mv $out/bin/{daemon,ivpn-service}
+  '';
+
+  postFixup = ''
+    mkdir -p $out/etc
+    cp -r $src/daemon/References/Linux/etc/* $out/etc/
+    cp -r $src/daemon/References/common/etc/* $out/etc/
+
+    patchShebangs --build $out/etc/firewall.sh $out/etc/splittun.sh $out/etc/client.down $out/etc/client.up
+
+    wrapProgram "$out/bin/ivpn-service" \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          iptables
+          gawk
+          util-linux
+        ]
+      }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Official IVPN Desktop app service daemon";
+    homepage = "https://www.ivpn.net/apps";
+    changelog = "https://github.com/ivpn/desktop-app/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      urandom
+      blenderfreaky
+    ];
+    mainProgram = "ivpn-service";
+  };
+}
diff --git a/pkgs/by-name/iv/ivpn-service/permissions.patch b/pkgs/by-name/iv/ivpn-service/permissions.patch
new file mode 100644
index 000000000000..72fdc4a591e9
--- /dev/null
+++ b/pkgs/by-name/iv/ivpn-service/permissions.patch
@@ -0,0 +1,27 @@
+diff --git a/daemon/service/platform/platform.go b/daemon/service/platform/platform.go
+index 941a99a7..df821c4d 100644
+--- a/daemon/service/platform/platform.go
++++ b/daemon/service/platform/platform.go
+@@ -111,12 +111,6 @@ func Init() (warnings []string, errors []error, logInfo []string) {
+ 	}
+
+ 	// checking file permissions
+-	if err := checkFileAccessRightsStaticConfig("openvpnCaKeyFile", openvpnCaKeyFile); err != nil {
+-		errors = append(errors, err)
+-	}
+-	if err := checkFileAccessRightsStaticConfig("openvpnTaKeyFile", openvpnTaKeyFile); err != nil {
+-		errors = append(errors, err)
+-	}
+
+ 	if len(openvpnUpScript) > 0 {
+ 		if err := checkFileAccessRightsExecutable("openvpnUpScript", openvpnUpScript); err != nil {
+@@ -149,9 +143,6 @@ func Init() (warnings []string, errors []error, logInfo []string) {
+ 	if err := checkFileAccessRightsExecutable("dnscryptproxyBinPath", dnscryptproxyBinPath); err != nil {
+ 		errors = append(errors, err)
+ 	}
+-	if err := checkFileAccessRightsStaticConfig("dnscryptproxyConfigTemplate", dnscryptproxyConfigTemplate); err != nil {
+-		errors = append(errors, err)
+-	}
+
+ 	if len(routeCommand) > 0 {
+ 		routeBinary := strings.Split(routeCommand, " ")[0]
diff --git a/pkgs/by-name/iv/ivpn/package.nix b/pkgs/by-name/iv/ivpn/package.nix
new file mode 100644
index 000000000000..77588419d9be
--- /dev/null
+++ b/pkgs/by-name/iv/ivpn/package.nix
@@ -0,0 +1,54 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  wirelesstools,
+  nix-update-script,
+}:
+
+let
+  version = "3.15.0";
+in
+buildGoModule rec {
+  pname = "ivpn";
+  inherit version;
+
+  buildInputs = [ wirelesstools ];
+
+  src = fetchFromGitHub {
+    owner = "ivpn";
+    repo = "desktop-app";
+    tag = "v${version}";
+    hash = "sha256-Y+oW/2WDkH/YydR+xSzEHPdCNKTmmsV4yEsju+OmDYE=";
+  };
+
+  modRoot = "cli";
+  vendorHash = "sha256-xZ1tMiv06fE2wtpDagKjHiVTPYWpj32hM6n/v9ZcgrE=";
+
+  proxyVendor = true; # .c file
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/ivpn/desktop-app/daemon/version._version=${version}"
+    "-X github.com/ivpn/desktop-app/daemon/version._time=1970-01-01"
+  ];
+
+  postInstall = ''
+    mv $out/bin/{cli,ivpn}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Official IVPN Desktop app";
+    homepage = "https://www.ivpn.net/apps";
+    changelog = "https://github.com/ivpn/desktop-app/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      urandom
+      blenderfreaky
+    ];
+    mainProgram = "ivpn";
+  };
+}
diff --git a/pkgs/tools/networking/ivpn/default.nix b/pkgs/tools/networking/ivpn/default.nix
deleted file mode 100644
index 7062967d0ad0..000000000000
--- a/pkgs/tools/networking/ivpn/default.nix
+++ /dev/null
@@ -1,118 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitHub,
-  lib,
-  wirelesstools,
-  makeWrapper,
-  wireguard-tools,
-  openvpn,
-  obfs4,
-  iproute2,
-  dnscrypt-proxy,
-  iptables,
-  gawk,
-  util-linux,
-  nix-update-script,
-}:
-
-builtins.mapAttrs
-  (
-    pname: attrs:
-    buildGoModule (
-      attrs
-      // rec {
-        inherit pname;
-        version = "3.15.0";
-
-        buildInputs = [
-          wirelesstools
-        ];
-
-        src = fetchFromGitHub {
-          owner = "ivpn";
-          repo = "desktop-app";
-          tag = "v${version}";
-          hash = "sha256-Y+oW/2WDkH/YydR+xSzEHPdCNKTmmsV4yEsju+OmDYE=";
-        };
-
-        proxyVendor = true; # .c file
-
-        ldflags = [
-          "-s"
-          "-w"
-          "-X github.com/ivpn/desktop-app/daemon/version._version=${version}"
-          "-X github.com/ivpn/desktop-app/daemon/version._time=1970-01-01"
-        ];
-
-        postInstall = ''
-          mv $out/bin/{${attrs.modRoot},${pname}}
-        '';
-
-        passthru.updateScript = nix-update-script { };
-
-        meta = {
-          description = "Official IVPN Desktop app";
-          homepage = "https://www.ivpn.net/apps";
-          changelog = "https://github.com/ivpn/desktop-app/releases/tag/v${version}";
-          license = lib.licenses.gpl3Only;
-          maintainers = with lib.maintainers; [
-            urandom
-            blenderfreaky
-          ];
-          mainProgram = "ivpn";
-        };
-      }
-    )
-  )
-  {
-    ivpn = {
-      modRoot = "cli";
-      vendorHash = "sha256-xZ1tMiv06fE2wtpDagKjHiVTPYWpj32hM6n/v9ZcgrE=";
-    };
-    ivpn-service = {
-      modRoot = "daemon";
-      vendorHash = "sha256-DVKSCcEeE7vI8aOYuEwk22n0wtF7MMDOyAgYoXYadwI=";
-      nativeBuildInputs = [ makeWrapper ];
-
-      patches = [ ./permissions.patch ];
-      postPatch = ''
-        substituteInPlace daemon/service/platform/platform_linux.go \
-          --replace 'openVpnBinaryPath = "/usr/sbin/openvpn"' \
-          'openVpnBinaryPath = "${openvpn}/bin/openvpn"' \
-          --replace 'routeCommand = "/sbin/ip route"' \
-          'routeCommand = "${iproute2}/bin/ip route"'
-
-        substituteInPlace daemon/netinfo/netinfo_linux.go \
-          --replace 'retErr := shell.ExecAndProcessOutput(log, outParse, "", "/sbin/ip", "route")' \
-          'retErr := shell.ExecAndProcessOutput(log, outParse, "", "${iproute2}/bin/ip", "route")'
-
-        substituteInPlace daemon/service/platform/platform_linux_release.go \
-          --replace 'installDir := "/opt/ivpn"' "installDir := \"$out\"" \
-          --replace 'obfsproxyStartScript = path.Join(installDir, "obfsproxy/obfs4proxy")' \
-          'obfsproxyStartScript = "${lib.getExe obfs4}"' \
-          --replace 'wgBinaryPath = path.Join(installDir, "wireguard-tools/wg-quick")' \
-          'wgBinaryPath = "${wireguard-tools}/bin/wg-quick"' \
-          --replace 'wgToolBinaryPath = path.Join(installDir, "wireguard-tools/wg")' \
-          'wgToolBinaryPath = "${wireguard-tools}/bin/wg"' \
-          --replace 'dnscryptproxyBinPath = path.Join(installDir, "dnscrypt-proxy/dnscrypt-proxy")' \
-          'dnscryptproxyBinPath = "${dnscrypt-proxy}/bin/dnscrypt-proxy"'
-      '';
-
-      postFixup = ''
-        mkdir -p $out/etc
-        cp -r $src/daemon/References/Linux/etc/* $out/etc/
-        cp -r $src/daemon/References/common/etc/* $out/etc/
-
-        patchShebangs --build $out/etc/firewall.sh $out/etc/splittun.sh $out/etc/client.down $out/etc/client.up
-
-        wrapProgram "$out/bin/ivpn-service" \
-          --suffix PATH : ${
-            lib.makeBinPath [
-              iptables
-              gawk
-              util-linux
-            ]
-          }
-      '';
-    };
-  }
diff --git a/pkgs/tools/networking/ivpn/permissions.patch b/pkgs/tools/networking/ivpn/permissions.patch
deleted file mode 100644
index 72fdc4a591e9..000000000000
--- a/pkgs/tools/networking/ivpn/permissions.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/daemon/service/platform/platform.go b/daemon/service/platform/platform.go
-index 941a99a7..df821c4d 100644
---- a/daemon/service/platform/platform.go
-+++ b/daemon/service/platform/platform.go
-@@ -111,12 +111,6 @@ func Init() (warnings []string, errors []error, logInfo []string) {
- 	}
-
- 	// checking file permissions
--	if err := checkFileAccessRightsStaticConfig("openvpnCaKeyFile", openvpnCaKeyFile); err != nil {
--		errors = append(errors, err)
--	}
--	if err := checkFileAccessRightsStaticConfig("openvpnTaKeyFile", openvpnTaKeyFile); err != nil {
--		errors = append(errors, err)
--	}
-
- 	if len(openvpnUpScript) > 0 {
- 		if err := checkFileAccessRightsExecutable("openvpnUpScript", openvpnUpScript); err != nil {
-@@ -149,9 +143,6 @@ func Init() (warnings []string, errors []error, logInfo []string) {
- 	if err := checkFileAccessRightsExecutable("dnscryptproxyBinPath", dnscryptproxyBinPath); err != nil {
- 		errors = append(errors, err)
- 	}
--	if err := checkFileAccessRightsStaticConfig("dnscryptproxyConfigTemplate", dnscryptproxyConfigTemplate); err != nil {
--		errors = append(errors, err)
--	}
-
- 	if len(routeCommand) > 0 {
- 		routeBinary := strings.Split(routeCommand, " ")[0]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b44a41637980..9ad2eac151b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1066,11 +1066,6 @@ with pkgs;
     iroh-dns-server
     ;
 
-  inherit (callPackages ../tools/networking/ivpn/default.nix { })
-    ivpn
-    ivpn-service
-    ;
-
   kanata-with-cmd = kanata.override { withCmd = true; };
 
   linux-router-without-wifi = linux-router.override { useWifiDependencies = false; };
