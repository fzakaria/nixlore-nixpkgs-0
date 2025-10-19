From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opennfs: init at unstable-2025-10-19
Date: Sun, 19 Oct 2025 06:12:59 +0000
Message-ID: <453442.patch.9bbec1aaf1e5@nixpkgs.nixlore.dev>
In-Reply-To: <453442@nixpkgs.nixlore.dev>
References: <453442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453442/commits/9bbec1aaf1e56fec970b613bd44ba9ec6aae9993
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/op/opennfs/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/op/opennfs/package.nix

diff --git a/pkgs/by-name/op/opennfs/package.nix b/pkgs/by-name/op/opennfs/package.nix
new file mode 100644
index 000000000000..4b3f1e75e00e
--- /dev/null
+++ b/pkgs/by-name/op/opennfs/package.nix
@@ -0,0 +1,29 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opennfs";
+
+  version = "unstable-2025-10-19";
+
+  src = fetchFromGitHub {
+    owner = "OpenNFS";
+    repo = "OpenNFS";
+    rev = "e78b6bbb0cab05ddc73b83f33f7d5716bbfe194a";
+    hash = "sha256-pNBUzheB4uGDclolx2Y7CRv3C/8rMtT2lOyvEsZ5JGA=";
+    fetchSubmodules = true;
+  };
+
+  meta = {
+    description = "An attempt to recreate the classic Need for Speed Games in open source";
+    homepage = "https://github.com/OpenNFS/OpenNFS";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      felixsinger
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
