From: "nuexq" <nuexqq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] batctl-tui: init at 2026.3.13
Date: Sun, 12 Jul 2026 20:39:59 +0000
Message-ID: <541191.patch.849d483b8976@nixpkgs.nixlore.dev>
In-Reply-To: <541191@nixpkgs.nixlore.dev>
References: <541191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541191/commits/849d483b89761fa5f597bc18bfcb49a5149e7811
X-GitHub-Login: nuexq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/batctl-tui/package.nix | 35 ++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ba/batctl-tui/package.nix

diff --git a/pkgs/by-name/ba/batctl-tui/package.nix b/pkgs/by-name/ba/batctl-tui/package.nix
new file mode 100644
index 000000000000..b04bc93dc6bc
--- /dev/null
+++ b/pkgs/by-name/ba/batctl-tui/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "batctl-tui";
+  version = "2026.3.13";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Ooooze";
+    repo = "batctl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-beRADDp3jqrM32ghaPz0IZLT9ZnHO1hnbCkeRz1h5bE=";
+  };
+
+  vendorHash = "sha256-irJksXupZGHzZ5vbFeI9laKi5+LyATc1lMxpMLLl69w=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Battery charge threshold manager for Linux laptops";
+    homepage = "https://github.com/Ooooze/batctl";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ nuexq ];
+    mainProgram = "batctl";
+  };
+})
