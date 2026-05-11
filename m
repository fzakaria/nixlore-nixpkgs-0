From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comigo: init at 1.2.30
Date: Mon, 11 May 2026 02:28:21 +0000
Message-ID: <518908.patch.93a095e5c6cb@nixpkgs.nixlore.dev>
In-Reply-To: <518908@nixpkgs.nixlore.dev>
References: <518908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518908/commits/93a095e5c6cb7accaeb35b3ec77b03aaaeec0932
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comigo/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/co/comigo/package.nix

diff --git a/pkgs/by-name/co/comigo/package.nix b/pkgs/by-name/co/comigo/package.nix
new file mode 100644
index 000000000000..d9909a213dc6
--- /dev/null
+++ b/pkgs/by-name/co/comigo/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "comigo";
+  version = "1.2.30";
+
+  src = fetchFromGitHub {
+    owner = "yumenaka";
+    repo = "comigo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JS+KgXmYEx3V5FnFqcDwFonxRHg5f5n8uH4MtpT0e3g=";
+  };
+
+  vendorHash = "sha256-OUmqbev7Eq79co8RdmwOF6fqcOWwwm6Kx4fbvd2DJU4=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Simple and Efficient Comic Reader";
+    homepage = "https://github.com/yumenaka/comigo";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ zendo ];
+    mainProgram = "comigo";
+  };
+})
