From: "Anton Andersson" <anton.andersson@protegrity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ssm: init at 1.0.0
Date: Mon, 24 Nov 2025 09:00:46 +0000
Message-ID: <464502.patch.c44bd148eee4@nixpkgs.nixlore.dev>
In-Reply-To: <464502@nixpkgs.nixlore.dev>
References: <464502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464502/commits/c44bd148eee4047d54547448502c2ea624b0095e
X-GitHub-Login: antonjah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssm/package.nix | 49 +++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ss/ssm/package.nix

diff --git a/pkgs/by-name/ss/ssm/package.nix b/pkgs/by-name/ss/ssm/package.nix
new file mode 100644
index 000000000000..a927a5b9be6d
--- /dev/null
+++ b/pkgs/by-name/ss/ssm/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ssm";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "antonjah";
+    repo = "ssm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y6TgTsw0m4qS2P0brQfN4IQnKbfc9Kb9AoxT2K4y2IM=";
+  };
+
+  vendorHash = "sha256-Hxe6a27bTbRan8Z+jHVQ3X5sQtlC5K47fIXrRCgfG/E=";
+
+  cgoSupport = false;
+
+  ldflags = [
+    "-w"
+    "-s"
+    "-extldflags '-static'"
+  ];
+
+  tags = [
+    "netgo"
+    "osusergo"
+  ];
+
+  buildMode = "exe";
+
+  meta = {
+    description = "TUI for managing ssh connections";
+    longDescription = ''
+      SSM is a terminal-based user interface (TUI) tool designed for managing SSH connections.
+      It provides an intuitive way to add, edit, and connect to SSH hosts directly from the command line.
+      Key features include fuzzy search for quick host selection, support for SSH config files,
+      and integration with tmux for session management. Built with simplicity and efficiency in mind,
+      SSM helps streamline SSH workflows for developers and system administrators.
+    '';
+    homepage = "https://github.com/antonjah/ssm";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ antonjah ];
+    mainProgram = "ssm";
+  };
+})
