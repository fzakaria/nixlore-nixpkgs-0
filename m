From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbedit: init at 0.2
Date: Tue, 05 Aug 2025 08:50:04 +0000
Message-ID: <431119.patch.8b590c2d7889@nixpkgs.nixlore.dev>
In-Reply-To: <431119@nixpkgs.nixlore.dev>
References: <431119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431119/commits/8b590c2d7889387e7fa18714083bfe59453a967e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rb/rbedit/package.nix | 41 ++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/rb/rbedit/package.nix

diff --git a/pkgs/by-name/rb/rbedit/package.nix b/pkgs/by-name/rb/rbedit/package.nix
new file mode 100644
index 000000000000..69c2bc9056f7
--- /dev/null
+++ b/pkgs/by-name/rb/rbedit/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "rbedit";
+  version = "0.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rakshasa";
+    repo = "rbedit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YvJvqLrvuCUBXr0nDIq7LoA400uOjw5gxhpndPi1azg=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Dependency-Free Bencode Editor";
+    longDescription = ''
+      A statically compiled and dependency-free Bencode editor in Go,
+      useful for command line use and scripts.
+    '';
+    homepage = "https://github.com/rakshasa/rbedit";
+    changelog = "https://github.com/rakshasa/rbedit/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "rbedit";
+  };
+})
