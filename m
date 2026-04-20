From: "Marijn Kneppers" <marijnkneppers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] squawker-vpn: init at 0.10.1 squawker-vpn: init at 0.10.1
Date: Mon, 20 Apr 2026 19:31:43 +0000
Message-ID: <511846.patch.58a810daeca6@nixpkgs.nixlore.dev>
In-Reply-To: <511846@nixpkgs.nixlore.dev>
References: <511846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511846/commits/58a810daeca6e481a3362e89126e008a36ba6d22
X-GitHub-Login: mandar1jn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squawker-vpn/package.nix | 46 ++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/sq/squawker-vpn/package.nix

diff --git a/pkgs/by-name/sq/squawker-vpn/package.nix b/pkgs/by-name/sq/squawker-vpn/package.nix
new file mode 100644
index 000000000000..bcc34f149244
--- /dev/null
+++ b/pkgs/by-name/sq/squawker-vpn/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "squawker-vpn";
+  version = "0.10.1";
+
+  src = fetchurl {
+    url = "https://squawker-vpn.vm.tryhackme.com/latest/squawker-vpn_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-vs8Dcb6JVqD09TP2OqLewLRq742l88pue4CFSoGw+Ec=";
+  };
+
+  unpackCmd = "dpkg -x $curSrc source";
+
+  nativeBuildInputs = [
+    dpkg
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -r ./{usr,lib} $out/
+
+    mkdir -p $out/bin
+    mv $out/usr/bin/squawker-vpn $out/bin/
+    substituteInPlace $out/usr/share/applications/squawker-vpn.desktop --replace "/usr/bin/squawker-vpn" "$out/bin/squawker-vpn"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://tryhackme.com/manage-account/access";
+    description = "Squawker VPN is a VPN application that helps you connect to THM VPN";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ mandar1jn ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [
+      "x86_64-linux"
+    ];
+  };
+})
