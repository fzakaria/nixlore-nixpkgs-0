From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yubikey-manager: install udev rules for OTP access
Date: Sun, 06 Dec 2026 21:35:00 +0000
Message-ID: <598472.patch.de9e571aedc0@nixpkgs.nixlore.dev>
In-Reply-To: <598472@nixpkgs.nixlore.dev>
References: <598472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598472/commits/de9e571aedc0805502af6765179c6c3347e89018
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/yu/yubikey-manager/69-yubikey.rules | 10 ++++++++++
 pkgs/by-name/yu/yubikey-manager/package.nix      | 10 ++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/yu/yubikey-manager/69-yubikey.rules

diff --git a/pkgs/by-name/yu/yubikey-manager/69-yubikey.rules b/pkgs/by-name/yu/yubikey-manager/69-yubikey.rules
new file mode 100644
index 000000000000..b7ddd2aa80ac
--- /dev/null
+++ b/pkgs/by-name/yu/yubikey-manager/69-yubikey.rules
@@ -0,0 +1,10 @@
+ACTION!="add|change", GOTO="yubico_end"
+
+# Udev rules for letting the console user access the Yubikey USB
+# device node, needed for challenge/response to work correctly.
+
+# Yubico Yubikey II
+ATTRS{idVendor}=="1050", ATTRS{idProduct}=="0010|0110|0111|0114|0116|0401|0403|0405|0407|0410", \
+    ENV{ID_SECURITY_TOKEN}="1"
+
+LABEL="yubico_end"
diff --git a/pkgs/by-name/yu/yubikey-manager/package.nix b/pkgs/by-name/yu/yubikey-manager/package.nix
index eed2cf332d63..73191e83b04c 100644
--- a/pkgs/by-name/yu/yubikey-manager/package.nix
+++ b/pkgs/by-name/yu/yubikey-manager/package.nix
@@ -5,6 +5,7 @@
   python3Packages,
   installShellFiles,
   procps,
+  udevCheckHook,
 
   buildPackages,
 }:
@@ -28,6 +29,9 @@ python3Packages.buildPythonPackage rec {
 
   nativeBuildInputs = [
     installShellFiles
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    udevCheckHook
   ];
 
   build-system = with python3Packages; [
@@ -50,6 +54,12 @@ python3Packages.buildPythonPackage rec {
   postInstall = ''
     installManPage man/ykman.1
   ''
+  # Grants the logged-in user access to the keyboard (OTP) interface, which
+  # systemd's default rules don't cover. Taken from the archived
+  # yubikey-personalization, as recommended by upstream's doc/Device_Permissions.adoc.
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 ${./69-yubikey.rules} $out/lib/udev/rules.d/69-yubikey.rules
+  ''
   + (
     let
       compOpts =
