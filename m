From: "yaaaarn" <30006414+yaaaarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsakura: init at 0.1.0
Date: Fri, 03 Jul 2026 23:03:23 +0000
Message-ID: <538265.patch.82b89a8afef7@nixpkgs.nixlore.dev>
In-Reply-To: <538265@nixpkgs.nixlore.dev>
References: <538265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538265/commits/82b89a8afef71b10d84ce119c3d6582a19c95243
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsakura/lock.json   | 17 +++++++++++++++++
 pkgs/by-name/ns/nsakura/package.nix | 27 +++++++++++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ns/nsakura/lock.json
 create mode 100644 pkgs/by-name/ns/nsakura/package.nix

diff --git a/pkgs/by-name/ns/nsakura/lock.json b/pkgs/by-name/ns/nsakura/lock.json
new file mode 100644
index 000000000000..ba6efe2ca450
--- /dev/null
+++ b/pkgs/by-name/ns/nsakura/lock.json
@@ -0,0 +1,17 @@
+{
+  "depends": [
+    {
+      "method": "fetchzip",
+      "path": "/nix/store/k3sxzm7qnkgnwkrfd8hc3gkwzbayb1h1-source",
+      "rev": "99a120f7f69868b94f5d35ce7e21dd12535de70c",
+      "sha256": "0hiic5yjsaw6sgl1jzmfpm5g6a5ckzmd29c3pzg30glchn2g94sk",
+      "url": "https://github.com/johnnovak/illwill/archive/99a120f7f69868b94f5d35ce7e21dd12535de70c.tar.gz",
+      "ref": "v0.4.1",
+      "packages": [
+        "illwill"
+      ],
+      "srcDir": ""
+    }
+  ]
+}
+
diff --git a/pkgs/by-name/ns/nsakura/package.nix b/pkgs/by-name/ns/nsakura/package.nix
new file mode 100644
index 000000000000..7143635d7529
--- /dev/null
+++ b/pkgs/by-name/ns/nsakura/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildNimPackage,
+  fetchFromGitHub,
+}:
+buildNimPackage rec {
+  pname = "nsakura";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "KornelHajto";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-/PAcHS0Yxhwp76FlyQXvBmlcSvaOsLtBEbgAKmmASIg=";
+  };
+
+  lockFile = ./lock.json;
+
+  meta = with lib; {
+    homepage = "https://github.com/KornelHajto/nsakura";
+    description = "Terminal cherry blossom screensaver";
+    license = lib.licenses.mit;
+    mainProgram = "nsakura";
+    maintainers = with lib.maintainers; [ yarn ];
+    platforms = lib.platforms.all;
+  };
+}
