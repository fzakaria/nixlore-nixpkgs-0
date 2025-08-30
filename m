From: "fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stash-clipboard: init at 0.4.0
Date: Sat, 30 Aug 2025 21:37:02 +0000
Message-ID: <438722.patch.fd58da0cab6f@nixpkgs.nixlore.dev>
In-Reply-To: <438722@nixpkgs.nixlore.dev>
References: <438722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438722/commits/fd58da0cab6f1906086d4002aec0a37f948528b5
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stash-clipboard/package.nix | 36 +++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/st/stash-clipboard/package.nix

diff --git a/pkgs/by-name/st/stash-clipboard/package.nix b/pkgs/by-name/st/stash-clipboard/package.nix
new file mode 100644
index 000000000000..cc2776327e1d
--- /dev/null
+++ b/pkgs/by-name/st/stash-clipboard/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "stash-clipboard";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "NotAShelf";
+    repo = "stash";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-L5UfPKzdU8qQIyXSCMglLhv22J7xInxg3NNKCLkxszM=";
+  };
+
+  cargoHash = "sha256-iXL3G1H8tNS1oPAoEvvx7qwWUef95NBU3dwlEe+34zw=";
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Wayland clipboard manager with fast persistent history and multi-media support";
+    homepage = "https://github.com/NotAShelf/stash";
+    changelog = "https://github.com/NotAShelf/stash/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mpl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      NotAShelf
+      fazzi
+    ];
+    mainProgram = "stash";
+  };
+})
