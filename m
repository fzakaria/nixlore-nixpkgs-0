From: "r0chd" <oskarrochowiak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sessiond-uaccess: init at 0.1.0
Date: Mon, 10 Aug 2026 18:14:44 +0000
Message-ID: <551223.patch.f97fe0f6856c@nixpkgs.nixlore.dev>
In-Reply-To: <551223@nixpkgs.nixlore.dev>
References: <551223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551223/commits/f97fe0f6856cb1e7a9466c09663f6d37bc3f635f
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sessiond-uaccess/package.nix | 44 ++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/se/sessiond-uaccess/package.nix

diff --git a/pkgs/by-name/se/sessiond-uaccess/package.nix b/pkgs/by-name/se/sessiond-uaccess/package.nix
new file mode 100644
index 000000000000..40892ba11741
--- /dev/null
+++ b/pkgs/by-name/se/sessiond-uaccess/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  acl,
+  udev,
+  fetchgit,
+  pkg-config,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "sessiond-uaccess";
+  version = "0.1.0";
+
+  cargoHash = "sha256-fdsMnG8a6+6ZCeE16vRkpX4BtJsbngvw4QTB3CNnMIM=";
+
+  src = fetchgit {
+    url = "https://tangled.org/did:plc:dkc53ch7wt7gilra4irpdqol";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZOXS4ZUrIKLmnXpqZ9trmR0of8daqbRSkHFKdEl+Rwg=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    acl
+    udev
+  ];
+
+  postInstall = ''
+    install -d $out/share/sessiond-uaccess
+    cp -r ${finalAttrs.src}/rules $out/share/sessiond-uaccess/
+  '';
+
+  meta = {
+    description = "Dynamic device access manager";
+    homepage = "https://tangled.org/r0chd.pl/sessiond-uaccess";
+    license = lib.licenses.gpl3Only;
+    maintainers = builtins.attrValues { inherit (lib.maintainers) r0chd; };
+    platforms = lib.platforms.linux;
+    mainProgram = "sessiond-uaccess";
+  };
+})
