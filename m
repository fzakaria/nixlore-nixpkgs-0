From: "space-shell" <j-n@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxicloud: init at 0.5.3
Date: Sat, 04 Apr 2026 19:36:59 +0000
Message-ID: <506724.patch.7c1fe3cd0413@nixpkgs.nixlore.dev>
In-Reply-To: <506724@nixpkgs.nixlore.dev>
References: <506724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506724/commits/7c1fe3cd0413fd45aa0ab14bb2bde95903d2dfc6
X-GitHub-Login: space-shell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fast and lightweight self-hosted cloud storage alternative to Nextcloud.
---
 pkgs/by-name/ox/oxicloud/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ox/oxicloud/package.nix

diff --git a/pkgs/by-name/ox/oxicloud/package.nix b/pkgs/by-name/ox/oxicloud/package.nix
new file mode 100644
index 000000000000..ef55d72dc53f
--- /dev/null
+++ b/pkgs/by-name/ox/oxicloud/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oxicloud";
+  version = "0.5.3";
+
+  src = fetchFromGitHub {
+    owner = "DioCrafts";
+    repo = "OxiCloud";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5OvqXjSTqJuwVSRhL/XcB0v6FLdLldOIclfMHd3OuEs=";
+  };
+
+  cargoHash = "sha256-ImM7jDquzuSdVRTG+JHZb7bTjjob4GGoLA1wRJCjA9c=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast and lightweight self-hosted cloud storage alternative to Nextcloud";
+    homepage = "https://github.com/DioCrafts/OxiCloud";
+    changelog = "https://github.com/DioCrafts/OxiCloud/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "oxicloud";
+    platforms = lib.platforms.linux;
+  };
+})
