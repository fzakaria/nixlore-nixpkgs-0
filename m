From: "&lt;3" <r@e926.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnix: init at v2.6.0
Date: Tue, 20 Oct 2026 07:06:23 +0000
Message-ID: <576263.patch.b2b6905bed38@nixpkgs.nixlore.dev>
In-Reply-To: <576263@nixpkgs.nixlore.dev>
References: <576263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576263/commits/b2b6905bed3834b9c5ec02f686be272897538818
X-GitHub-Login: kleiner3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnix/package.nix | 36 ++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnix/package.nix

diff --git a/pkgs/by-name/gn/gnix/package.nix b/pkgs/by-name/gn/gnix/package.nix
new file mode 100644
index 000000000000..feed753b039a
--- /dev/null
+++ b/pkgs/by-name/gn/gnix/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromCodeberg,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "gnix";
+  version = "v2.6.0";
+
+  src = fetchFromCodeberg {
+    owner = "metamuffin";
+    repo = "gnix";
+    tag = finalAttrs.version;
+    hash = "sha256-3kA8vEE4rN23ke+bBxjgTBCfk+NMYJjnTHM8xtiaCiw=";
+  };
+
+  cargoHash = "sha256-CxUiBms8m0cYDPuhrJQIP36mpgmSGkWxnElw1UHFy5Y=";
+
+  meta = {
+    description = " A simple stupid reverse proxy";
+    homepage = "https://codeberg.org/metamuffin/gnix";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      kleiner3
+    ];
+
+    # tested on, probably works on more
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
