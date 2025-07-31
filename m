From: "Hendrik Sokolowski" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] nextcloud-spreed-signaling: init at 2.0.3 (#392811)
Date: Thu, 31 Jul 2025 12:06:21 +0000
Message-ID: <429827.patch.e867ce876e6f@nixpkgs.nixlore.dev>
In-Reply-To: <429827@nixpkgs.nixlore.dev>
References: <429827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429827/commits/e867ce876e6f80529ddf1a5dc54dcbd9d0513f6b
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 52e7ef8d620830b7a6a53ef1b0dbfac0812f4b55)
---
 .../ne/nextcloud-spreed-signaling/package.nix | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix

diff --git a/pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix b/pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix
new file mode 100644
index 000000000000..4f47573bf675
--- /dev/null
+++ b/pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "nextcloud-spreed-signaling";
+  version = "2.0.3";
+
+  src = fetchFromGitHub {
+    owner = "strukturag";
+    repo = "nextcloud-spreed-signaling";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JBYhmIXDpovkXM8oYO3B9n2bs+H0GjmuT4Dl3gEQjPo=";
+  };
+
+  vendorHash = "sha256-MGz0tj6QwDXYDtamgN6d5yfIFHToE+XF3HYVsFRxHhM=";
+
+  strictDeps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Dedicated signaling backend for nextcloud talk";
+    homepage = "https://github.com/strukturag/nextcloud-spreed-signaling";
+    downloadPage = "https://github.com/strukturag/nextcloud-spreed-signaling/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/strukturag/nextcloud-spreed-signaling/releases/tag/v${finalAttrs.version}";
+    mainProgram = "server";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      hensoko
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
