From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmmpr: init at 0.1.1
Date: Wed, 28 Jan 2026 20:00:42 +0000
Message-ID: <484837.patch.3e736b3adaee@nixpkgs.nixlore.dev>
In-Reply-To: <484837@nixpkgs.nixlore.dev>
References: <484837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484837/commits/3e736b3adaeed01e4c305d39256e3db91a40153c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmmpr/package.nix | 43 +++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/tm/tmmpr/package.nix

diff --git a/pkgs/by-name/tm/tmmpr/package.nix b/pkgs/by-name/tm/tmmpr/package.nix
new file mode 100644
index 000000000000..448ccfb2e7ab
--- /dev/null
+++ b/pkgs/by-name/tm/tmmpr/package.nix
@@ -0,0 +1,43 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tmmpr";
+  version = "0.1.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tanciaku";
+    repo = "tmmpr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-utglXs20gGRWuxp33F+YOxEBc/MN9qBhDeYDt8R74y8=";
+  };
+
+  cargoHash = "sha256-HWR9txADPmO5HwRZ/mskYxtUqe7w+1wkSr/cib40A3w=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal mind mapper";
+    longDescription = ''
+      tmmpr is a terminal application that lets you create, organize,
+      and connect notes on an infinite canvas.  Think of it as a
+      digital whiteboard in your terminal where you can freely place
+      notes anywhere and draw connections between them.
+
+      The application is entirely keyboard-driven, offering efficient
+      navigation and control through vim-inspired keybindings.
+      Perfect for brainstorming, project planning, or organizing
+      complex ideas.
+    '';
+    homepage = "https://github.com/tanciaku/tmmpr";
+    changelog = "https://github.com/tanciaku/tmmpr/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "tmmpr";
+  };
+})
