From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libigloo: init at 0.9.5
Date: Thu, 01 Jan 2026 18:21:07 +0000
Message-ID: <475979.patch.d91f451ef05e@nixpkgs.nixlore.dev>
In-Reply-To: <475979@nixpkgs.nixlore.dev>
References: <475979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475979/commits/d91f451ef05e45e39793248d2d29f857ad34b56d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libigloo/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/li/libigloo/package.nix

diff --git a/pkgs/by-name/li/libigloo/package.nix b/pkgs/by-name/li/libigloo/package.nix
new file mode 100644
index 000000000000..89dc3a318127
--- /dev/null
+++ b/pkgs/by-name/li/libigloo/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  rhash,
+  icecast,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libigloo";
+  version = "0.9.5";
+
+  src = fetchurl {
+    url = "https://downloads.xiph.org/releases/igloo/libigloo-${finalAttrs.version}.tar.gz";
+    hash = "sha256-6iLpEZ96IYiBD5kQDFFVxnYtRZWuITuawp5ptPC4cok=";
+  };
+
+  buildInputs = [ rhash ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Generic C framework used and developed by the Icecast project";
+    license = lib.licenses.gpl2Only;
+    inherit (icecast.meta) maintainers;
+  };
+})
