From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] meshtastic: init at 2.7.5
Date: Sun, 30 Nov 2025 09:12:40 +0000
Message-ID: <466509.patch.70df7c89ee53@nixpkgs.nixlore.dev>
In-Reply-To: <466509@nixpkgs.nixlore.dev>
References: <466509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466509/commits/70df7c89ee5369147933380b1fadd0a8172f454b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshtastic/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)
 create mode 100644 pkgs/by-name/me/meshtastic/package.nix

diff --git a/pkgs/by-name/me/meshtastic/package.nix b/pkgs/by-name/me/meshtastic/package.nix
new file mode 100644
index 000000000000..a30cef9d3dd1
--- /dev/null
+++ b/pkgs/by-name/me/meshtastic/package.nix
@@ -0,0 +1,7 @@
+{ lib, python3Packages }:
+
+python3Packages.toPythonApplication (
+  python3Packages.meshtastic.overridePythonAttrs (prev: {
+    dependencies = prev.dependencies ++ lib.concatAttrValues prev.optional-dependencies;
+  })
+)
