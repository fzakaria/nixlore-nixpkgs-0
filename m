From: "Andrey Kuznetsov" <fear@loathing.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccsync: init at 0.1.5
Date: Wed, 29 Oct 2025 13:08:03 +0000
Message-ID: <456721.patch.1be2fe74d673@nixpkgs.nixlore.dev>
In-Reply-To: <456721@nixpkgs.nixlore.dev>
References: <456721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456721/commits/1be2fe74d67383cded09438ff03fcb8ac220033f
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccsync/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/cc/ccsync/package.nix

diff --git a/pkgs/by-name/cc/ccsync/package.nix b/pkgs/by-name/cc/ccsync/package.nix
new file mode 100644
index 000000000000..b07b1281e054
--- /dev/null
+++ b/pkgs/by-name/cc/ccsync/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ccsync";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "onsails";
+    repo = "ccsync";
+    tag = "ccsync-v${finalAttrs.version}";
+    hash = "sha256-+Bcm7j5Z7KG1rvHF/oysci1WM7uvw8mDXcNhP4mtQBU=";
+  };
+
+  cargoHash = "sha256-/wL3/Cs4Z23TVqGtcnP3u2j0k4bwUntN9nrtAZDvCig=";
+
+  meta = {
+    description = "Sync your Claude Code agents, skills, and commands between global and project configurations";
+    homepage = "https://github.com/onsails/ccsync";
+    changelog = "https://github.com/onsails/ccsync/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "ccsync";
+    maintainers = with lib.maintainers; [ onsails ];
+  };
+})
