From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] digibyted: add withGui ? false variant to digibyte
Date: Wed, 08 Apr 2026 20:36:44 +0000
Message-ID: <508064.patch.1fcc46ffaa2c@nixpkgs.nixlore.dev>
In-Reply-To: <508064@nixpkgs.nixlore.dev>
References: <508064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508064/commits/1fcc46ffaa2c685674a5ceb10258581e4cc08323
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/digibyted/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/di/digibyted/package.nix

diff --git a/pkgs/by-name/di/digibyted/package.nix b/pkgs/by-name/di/digibyted/package.nix
new file mode 100644
index 000000000000..7e01d9ffb6f9
--- /dev/null
+++ b/pkgs/by-name/di/digibyted/package.nix
@@ -0,0 +1,11 @@
+{
+  digibyte,
+  ...
+}@args:
+
+digibyte.override (
+  {
+    withGui = false;
+  }
+  // removeAttrs args [ "digibyte" ]
+)
