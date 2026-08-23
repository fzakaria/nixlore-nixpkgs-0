From: "Hadi" <112569860+anotherhadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbguard-tui: init at 1.3.0
Date: Sun, 23 Aug 2026 17:15:55 +0000
Message-ID: <555800.patch.cd6b750e3c13@nixpkgs.nixlore.dev>
In-Reply-To: <555800@nixpkgs.nixlore.dev>
References: <555800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555800/commits/cd6b750e3c13ad3ea4005e27206be013360ec742
X-GitHub-Login: anotherhadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |  5 ++++
 pkgs/by-name/us/usbguard-tui/package.nix | 36 ++++++++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/us/usbguard-tui/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0b84d26e9694..3d9fae330f13 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2024,6 +2024,11 @@
     githubId = 29845794;
     name = "Duncan Russell";
   };
+  anotherhadi = {
+    github = "anotherhadi";
+    githubId = 112569860;
+    name = "Hadi";
+  };
   anpin = {
     email = "pavel@anpin.fyi";
     github = "anpin";
diff --git a/pkgs/by-name/us/usbguard-tui/package.nix b/pkgs/by-name/us/usbguard-tui/package.nix
new file mode 100644
index 000000000000..0188564deff4
--- /dev/null
+++ b/pkgs/by-name/us/usbguard-tui/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "usbguard-tui";
+  version = "1.3.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "anotherhadi";
+    repo = "usbguard-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Z72ZQ1jYFK9itc93fBVQUQJbx2Iw4K1l1k3GCbUO8AU=";
+  };
+
+  vendorHash = "sha256-O9DG0pxRKt8VwpZdyvoQ4wsfEbsh5npmwocmtcm2IfA=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Terminal UI for managing USB devices via usbguard, with keybindings & mouse support";
+    homepage = "https://github.com/anotherhadi/usbguard-tui";
+    changelog = "https://github.com/anotherhadi/usbguard-tui/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anotherhadi ];
+    mainProgram = "usbguard-tui";
+    platforms = lib.platforms.linux;
+  };
+})
