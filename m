From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nekobox-core: init at 5.11.28.3
Date: Tue, 29 Sep 2026 14:17:17 +0000
Message-ID: <568280.patch.58af15246ba7@nixpkgs.nixlore.dev>
In-Reply-To: <568280@nixpkgs.nixlore.dev>
References: <568280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568280/commits/58af15246ba7369ab3409b4b236c409d6ee4ae04
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nekobox-core/package.nix | 64 ++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/ne/nekobox-core/package.nix

diff --git a/pkgs/by-name/ne/nekobox-core/package.nix b/pkgs/by-name/ne/nekobox-core/package.nix
new file mode 100644
index 000000000000..5c6aa4cf867f
--- /dev/null
+++ b/pkgs/by-name/ne/nekobox-core/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "nekobox-core";
+  version = "5.11.28.3";
+
+  src = fetchFromGitHub {
+    owner = "qr243vbi";
+    repo = "nekobox";
+    rev = finalAttrs.version;
+    hash = "sha256-M8gFf7s9/8IFZRDbuQNAZSoQwgEgvzdOeEkjn/7gXGY=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  modRoot = "core/server";
+
+  vendorHash = "sha256-NoKjOaXR97OJc4VdPmXzPIJAFR0xRZ7a19s2DvvSOYk=";
+
+  subPackages = [ "." ];
+
+  tags = [
+    "with_clash_api"
+    "with_gvisor"
+    "with_quic"
+    "with_wireguard"
+    "with_utls"
+    "with_dhcp"
+    "with_tailscale"
+    "with_shadowtls"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/sagernet/sing-box/constant.Version=${finalAttrs.version}"
+    "-X internal/godebug.defaultGODEBUG=multipathtcp=0"
+    "-checklinkname=0"
+  ];
+
+  env = {
+    CGO_ENABLED = 0;
+  };
+
+  preBuild = ''
+    # Compile the elevated_resolvctl helper so //go:embed finds it
+    $CC -O3 -s stub/elevated_resolvctl.c -o elevated_resolvctl
+  '';
+
+  meta = {
+    description = "Proxy core for NekoBox/NyameBox, powered by sing-box and Thrift";
+    homepage = "https://github.com/qr243vbi/nekobox";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ aliheidary1381 ];
+    mainProgram = "nekobox_core";
+    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
+  };
+})
