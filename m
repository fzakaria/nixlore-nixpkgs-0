From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waypoint: init at 0-unstable-2025-06-10
Date: Sun, 22 Feb 2026 20:22:08 +0000
Message-ID: <493124.patch.99a80e936e7b@nixpkgs.nixlore.dev>
In-Reply-To: <493124@nixpkgs.nixlore.dev>
References: <493124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493124/commits/99a80e936e7bbb95ba85a511168e3febb3bb5271
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waypoint/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/wa/waypoint/package.nix

diff --git a/pkgs/by-name/wa/waypoint/package.nix b/pkgs/by-name/wa/waypoint/package.nix
new file mode 100644
index 000000000000..bd336faa5431
--- /dev/null
+++ b/pkgs/by-name/wa/waypoint/package.nix
@@ -0,0 +1,33 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "waypoint";
+  version = "0-unstable-2025-06-10";
+
+  src = fetchFromGitHub {
+    owner = "tadeokondrak";
+    repo = "waypoint";
+    rev = "bfd3a4ddf75b0be933ea8954f7db0fdb6fd22fab";
+    hash = "sha256-WUsJlZAmIhKMNuQI74fyiUCLvQ321bz2vkSHJ8YVLbg=";
+  };
+
+  cargoHash = "sha256-U2xHFII0FMG9Zc+2W3JguBIXIgtfWIHWsUUDxnjoF5U=";
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Move and click the mouse pointer with keyboard controls";
+    homepage = "https://github.com/tadeokondrak/waypoint";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "waypoint";
+    platforms = lib.platforms.linux;
+  };
+})
