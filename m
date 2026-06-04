From: "Rignchen" <rinchendemort@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] worm-hole: init at 4.0.1
Date: Thu, 04 Jun 2026 23:59:05 +0000
Message-ID: <528166.patch.c0b2e6083f1a@nixpkgs.nixlore.dev>
In-Reply-To: <528166@nixpkgs.nixlore.dev>
References: <528166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528166/commits/c0b2e6083f1aa17500c3e17d00c0b3b6d4691488
X-GitHub-Login: Rignchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestions from code review kybe236

Co-authored-by: kybe <kybe@kybe.xyz>
---
 pkgs/by-name/wo/worm-hole/package.nix | 31 +++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/wo/worm-hole/package.nix

diff --git a/pkgs/by-name/wo/worm-hole/package.nix b/pkgs/by-name/wo/worm-hole/package.nix
new file mode 100644
index 000000000000..99ea468746d9
--- /dev/null
+++ b/pkgs/by-name/wo/worm-hole/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "worm-hole";
+  version = "4.0.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "Rignchen";
+    repo = "worm_hole";
+    tag = finalAttrs.version;
+    hash = "sha256-G19bHpHpyMAGJQ9JIKBXTJDEo+UU1mRWlNTmmSUNRWo=";
+  };
+
+  cargoHash = "sha256-Yo/vAO4rCPNKmVT8cxO7VjBvr3M8iYxPQanlJVc+e3E=";
+
+  meta = {
+    description = "CLI tool to easily jump between directories";
+    homepage = "https://gitlab.com/Rignchen/worm_hole";
+    changelog = "https://gitlab.com/Rignchen/worm_hole/-/releases/${finalAttrs.src.tag}";
+    mainProgram = "worm_hole";
+    maintainers = with lib.maintainers; [ rignchen ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+  };
+})
