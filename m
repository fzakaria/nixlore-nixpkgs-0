From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] xrt-lib-with-xdna: init
Date: Fri, 27 Feb 2026 19:00:18 +0000
Message-ID: <494907.patch.1bcf7c19b2c4@nixpkgs.nixlore.dev>
In-Reply-To: <494907@nixpkgs.nixlore.dev>
References: <494907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494907/commits/1bcf7c19b2c4de02079044fd95220b5fd0c3a7e7
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xrt-lib-with-xdna/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/xr/xrt-lib-with-xdna/package.nix

diff --git a/pkgs/by-name/xr/xrt-lib-with-xdna/package.nix b/pkgs/by-name/xr/xrt-lib-with-xdna/package.nix
new file mode 100644
index 000000000000..a1bf53966cd0
--- /dev/null
+++ b/pkgs/by-name/xr/xrt-lib-with-xdna/package.nix
@@ -0,0 +1,15 @@
+{
+  symlinkJoin,
+  xrt,
+  xdna-driver,
+}:
+
+symlinkJoin {
+  pname = "xrt-lib-with-xdna";
+  inherit (xrt) version meta;
+
+  paths = [
+    xrt.lib
+    xdna-driver
+  ];
+}
