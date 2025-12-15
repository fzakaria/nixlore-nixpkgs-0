From: "Inarizxc" <veprevmaksim08@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vex-tui: init at 2.0.1
Date: Mon, 15 Dec 2025 19:48:52 +0000
Message-ID: <471120.patch.44751112653e@nixpkgs.nixlore.dev>
In-Reply-To: <471120@nixpkgs.nixlore.dev>
References: <471120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471120/commits/44751112653e5d49cd9df6b7749bc802f00d646d
X-GitHub-Login: Inarizxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vex-tui/package.nix | 36 +++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ve/vex-tui/package.nix

diff --git a/pkgs/by-name/ve/vex-tui/package.nix b/pkgs/by-name/ve/vex-tui/package.nix
new file mode 100644
index 000000000000..d58f2b7d7b45
--- /dev/null
+++ b/pkgs/by-name/ve/vex-tui/package.nix
@@ -0,0 +1,36 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule (finalAttrs: {
+  pname = "vex-tui";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "CodeOne45";
+    repo = "vex-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NHGqfdto2geJD9FUFMC/MEpGocNrRN8gtJ0J/6kSJkc=";
+  };
+
+  vendorHash = "sha256-PvaV0tJjIVppB36Cxg4aAKX0MBjgFC5S4GTs1zHxCCU=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/{vex-tui,vex}
+  '';
+
+  meta = {
+    description = "Beautiful, fast, and feature-rich terminal-based Excel and CSV viewer built with Go";
+    homepage = "https://github.com/CodeOne45/vex-tui";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Inarizxc ];
+    platforms = lib.platforms.linux;
+  };
+})
