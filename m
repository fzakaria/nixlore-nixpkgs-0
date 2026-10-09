From: "frakappa" <francesco.cappetti+github@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libron: init at 0.30
Date: Fri, 09 Oct 2026 15:58:44 +0000
Message-ID: <572170.patch.74ea7f73e49a@nixpkgs.nixlore.dev>
In-Reply-To: <572170@nixpkgs.nixlore.dev>
References: <572170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572170/commits/74ea7f73e49ab11ceaf6924dbfccb162f7d1a4d7
X-GitHub-Login: fcappetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libron/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/li/libron/package.nix

diff --git a/pkgs/by-name/li/libron/package.nix b/pkgs/by-name/li/libron/package.nix
new file mode 100644
index 000000000000..03ef752ff9bb
--- /dev/null
+++ b/pkgs/by-name/li/libron/package.nix
@@ -0,0 +1,30 @@
+{
+  stdenvNoCC,
+  fetchzip,
+  installFonts,
+  lib,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "libron";
+  version = "0.30";
+
+  src = fetchzip {
+    url = "https://github.com/nicoverbruggen/libron/releases/download/v${version}/Libron.zip";
+    hash = "sha256-xMJYczAUJw/7nX+Hi8YKOyBxOKYrD2YjIQEA+nqb2Io=";
+    stripRoot = false;
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ installFonts ];
+
+  meta = {
+    description = "A manually tuned font revision of Readerly, optimized for digital reading and e-readers";
+    homepage = "https://github.com/nicoverbruggen/libron";
+    license = lib.licenses.ofl;
+    maintainers = [ lib.maintainers.frakappa ];
+    platforms = lib.platforms.all;
+  };
+}
