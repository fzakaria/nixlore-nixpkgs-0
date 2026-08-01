From: "sudosubin" <sudosubin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-attach: init at 0.4.2
Date: Sat, 01 Aug 2026 16:36:49 +0000
Message-ID: <548126.patch.da88797429d6@nixpkgs.nixlore.dev>
In-Reply-To: <548126@nixpkgs.nixlore.dev>
References: <548126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548126/commits/da88797429d6d41959d5cd9327474db940d238c1
X-GitHub-Login: sudosubin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-attach/package.nix | 43 +++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-attach/package.nix

diff --git a/pkgs/by-name/gh/gh-attach/package.nix b/pkgs/by-name/gh/gh-attach/package.nix
new file mode 100644
index 000000000000..8c27918db4ee
--- /dev/null
+++ b/pkgs/by-name/gh/gh-attach/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gh-attach";
+  version = "0.4.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sudosubin";
+    repo = "gh-attach";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-pe0lzjSI19QsFhQ4MnDFEzIFi2zoZU8lM9AI7fMX7CU=";
+  };
+
+  vendorHash = "sha256-q4ZI6sCbId0TTJQwrPOQC0pse4tqegK+btoQ4PUcAOE=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/sudosubin/gh-attach/releases/tag/${finalAttrs.src.rev}";
+    description = "GitHub CLI extension to upload and download images and files as user-attachments";
+    longDescription = ''
+      Uploads a local file such as a screenshot, image, PDF, zip, or video to
+      GitHub user-attachments, downloads GitHub user-attachments, and embeds
+      local files in a pull request, issue, or comment.
+    '';
+    homepage = "https://github.com/sudosubin/gh-attach";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sudosubin ];
+    mainProgram = "gh-attach";
+  };
+})
