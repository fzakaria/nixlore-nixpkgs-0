From: "Sanfer" <sanferdsouza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nordvpn: init at 4.2.0
Date: Mon, 01 Sep 2025 20:03:08 +0000
Message-ID: <439308.patch.ab29c8ea7176@nixpkgs.nixlore.dev>
In-Reply-To: <439308@nixpkgs.nixlore.dev>
References: <439308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439308/commits/ab29c8ea71762998b7450494815e2f3422b68c77
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nordvpn/gokogiri-xpath-expression.patch   |  10 +
 pkgs/by-name/no/nordvpn/package.nix           | 174 ++++++++++++++++++
 2 files changed, 184 insertions(+)
 create mode 100644 pkgs/by-name/no/nordvpn/gokogiri-xpath-expression.patch
 create mode 100644 pkgs/by-name/no/nordvpn/package.nix

diff --git a/pkgs/by-name/no/nordvpn/gokogiri-xpath-expression.patch b/pkgs/by-name/no/nordvpn/gokogiri-xpath-expression.patch
new file mode 100644
index 000000000000..d2dffe5cb07e
--- /dev/null
+++ b/pkgs/by-name/no/nordvpn/gokogiri-xpath-expression.patch
@@ -0,0 +1,10 @@
+--- vendor/github.com/jbowtie/gokogiri/xpath/expression.go
++++ vendor/github.com/jbowtie/gokogiri/xpath/expression.go
+@@ -3,6 +3,7 @@
+ /*
+ #include <libxml/xpath.h>
+ #include <libxml/xpathInternals.h>
++#include <stdlib.h>
+ #include <string.h>
+ 
+ void check_xpath_syntax_noop(void *ctx, const char *fmt, ...) {
diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
new file mode 100644
index 000000000000..b9c68c7238f4
--- /dev/null
+++ b/pkgs/by-name/no/nordvpn/package.nix
@@ -0,0 +1,174 @@
+{
+  appendOverlays,
+  buildGoModule,
+  copyDesktopItems,
+  e2fsprogs,
+  fetchFromGitHub,
+  iproute2,
+  iptables,
+  lib,
+  libxml2_13,
+  makeDesktopItem,
+  makeWrapper,
+  openvpn,
+  pkg-config,
+  procps,
+  systemdMinimal,
+  wireguard-tools,
+}:
+let
+  tunnelblickSrc = fetchFromGitHub {
+    owner = "Tunnelblick";
+    repo = "Tunnelblick";
+    tag = "v8.0";
+    hash = "sha256-Kj/F7hI6E+giT+4iGDUjXCLgy/6jcohtTWtLXOpZfo0=";
+  };
+
+  patchedOpenvpn = openvpn.overrideAttrs (old: {
+    patches =
+      (old.patches or [ ])
+      ++ (lib.map
+        (fname: "${tunnelblickSrc}/third_party/sources/openvpn/openvpn-${old.version}/patches/${fname}")
+        [
+          "02-tunnelblick-openvpn_xorpatch-a.diff"
+          "03-tunnelblick-openvpn_xorpatch-b.diff"
+          "04-tunnelblick-openvpn_xorpatch-c.diff"
+          "05-tunnelblick-openvpn_xorpatch-d.diff"
+          "06-tunnelblick-openvpn_xorpatch-e.diff"
+        ]
+      );
+  });
+
+in
+buildGoModule (finalAttrs: {
+  pname = "nordvpn";
+  version = "4.2.0";
+
+  src = fetchFromGitHub {
+    owner = "NordSecurity";
+    repo = "nordvpn-linux";
+    tag = finalAttrs.version;
+    hash = "sha256-9uh/UkOS84tVeW/d6qQ6bYPXzGXEoD21QHzrcMcdj7M=";
+  };
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    # cgo build dependencies go here
+    # https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.section.md#envcgo_enabled-var-go-cgo_enabled
+    # libxml2 2.14.[0-4] breaks daemon
+    libxml2_13
+  ];
+
+  vendorHash = "sha256-eUM69CQjbML8fWRG8H3w6x4M+E51YrXX/UCUFHerQmM=";
+
+  modPostBuild = ''
+    patch -p0 < ${./gokogiri-xpath-expression.patch}
+  '';
+
+  preBuild = ''
+    # use path $out/bin instead of /usr/lib
+    substituteInPlace internal/constants.go --replace-fail /usr/lib/nordvpn "$out/bin"
+
+    # use path <<openvpnPatch>>/bin/openvpn instead of /usr/lib/nordvpn/openvpn
+    old_ovpn_path='filepath.Join(internal.AppDataPathStatic, "openvpn")'
+    new_ovpn_path=\"${patchedOpenvpn}/bin/openvpn\"
+    substituteInPlace daemon/vpn/openvpn/config.go --replace-fail "$old_ovpn_path" "$new_ovpn_path"
+  '';
+
+  ldflags = [
+    "-X main.Environment=prod"
+    "-X main.Hash=${finalAttrs.version}"
+    # changing the salt would result in nordvpnd crash for existing users
+    "-X main.Salt=f1nd1ngn3m0"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  subPackages = [
+    "cmd/cli"
+    "cmd/daemon"
+    "cmd/norduser"
+  ];
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    go test ./cli
+    # skip tests that require network access
+    go test ./daemon -skip 'TestTransports|TestH1Transport_RoundTrip'
+    go test ./norduser
+
+    runHook postCheck
+  '';
+
+  postInstall = ''
+    # rename to standard names
+    BIN_DIR=$out/bin
+    install $BIN_DIR/cli $BIN_DIR/nordvpn
+    install $BIN_DIR/daemon $BIN_DIR/nordvpnd
+    install $BIN_DIR/norduser $BIN_DIR/norduserd
+    rm $BIN_DIR/{cli,daemon,norduser}
+
+    # nordvpn needs icons for the system tray and notifications
+    ASSETS_PATH=$out/share/icons/hicolor/scalable/apps
+    install -D assets/icon.svg $ASSETS_PATH/nordvpn.svg
+    for file in assets/*; do
+      install "$file" "$ASSETS_PATH/nordvpn-$(basename $file)"
+    done
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/nordvpnd --set PATH ${
+      lib.makeBinPath [
+        e2fsprogs
+        iproute2
+        iptables
+        patchedOpenvpn
+        procps
+        systemdMinimal
+        wireguard-tools
+      ]
+    }
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      categories = [ "Network" ];
+      comment = finalAttrs.meta.description;
+      desktopName = "nordvpn";
+      exec = "nordvpn click %u";
+      icon = "nordvpn";
+      mimeTypes = [ "x-scheme-handler/nordvpn" ];
+      name = "nordvpn";
+      terminal = true;
+      type = "Application";
+    })
+  ];
+
+  meta = {
+    description = "NordVPN application for Linux";
+    longDescription = ''
+      NordVPN application for Linux.
+      This package currently does not support meshnet.
+      Additionally, if you enable firewall via `networking.firewall.enable = true;`,
+      then you should also set `networking.firewall.checkReversePath = "loose";`.
+      Example usage:
+      ```
+      sudo nordvpnd
+      sudo chown myuser:nordvpn /run/nordvpn/nordvpnd.sock
+      nordvpn c
+      ```
+      Contributions welcome!
+    '';
+    homepage = "https://github.com/nordsecurity/nordvpn-linux";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ different-error ];
+    platforms = lib.platforms.linux;
+  };
+})
