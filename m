From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] windscribe-wstunnel: init at 1.0.7
Date: Mon, 07 Sep 2026 01:09:16 +0000
Message-ID: <560735.patch.e40d7aeeb6ef@nixpkgs.nixlore.dev>
In-Reply-To: <560735@nixpkgs.nixlore.dev>
References: <560735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560735/commits/e40d7aeeb6efea4ad97de15e4d2963abb5b89ad9
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wi/windscribe-wstunnel/package.nix        | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/wi/windscribe-wstunnel/package.nix

diff --git a/pkgs/by-name/wi/windscribe-wstunnel/package.nix b/pkgs/by-name/wi/windscribe-wstunnel/package.nix
new file mode 100644
index 000000000000..7dcfda268405
--- /dev/null
+++ b/pkgs/by-name/wi/windscribe-wstunnel/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "windscribe-wstunnel";
+  version = "1.0.7";
+
+  src = fetchFromGitHub {
+    owner = "Windscribe";
+    repo = "wstunnel";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-m1vy6yQKE4PSAcYRvHIz0f3Mc08NB9OdZwhB0zk0LjA=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  proxyVendor = true;
+  vendorHash = "sha256-EChb+QiY4A1/XUnjCx9gAdrsNaSwiJ1r55gY/W74F5s=";
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  postInstall = ''
+    mv $out/bin/wstunnel $out/bin/windscribe-wstunnel
+  '';
+
+  meta = {
+    license = lib.licenses.gpl3Only;
+    description = "Tunnel proxy to wrap OpenVPN TCP traffic in to websocket or regular TCP traffic as a means to bypass OpenVPN blocks.";
+    homepage = "https://github.com/Windscribe/wstunnel";
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ aliheidary1381 ];
+    mainProgram = "windscribe-wstunnel";
+  };
+})
