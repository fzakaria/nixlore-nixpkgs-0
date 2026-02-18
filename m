From: "woynert" <woynertgamer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] boomer: init at 0-unstable-2024-02-08
Date: Wed, 18 Feb 2026 13:58:33 +0000
Message-ID: <491769.patch.44017752d4b8@nixpkgs.nixlore.dev>
In-Reply-To: <491769@nixpkgs.nixlore.dev>
References: <491769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491769/commits/44017752d4b811397d647aebb1e36f4fb86d96db
X-GitHub-Login: Woynert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boomer/lock.json   | 28 +++++++++++++++++++
 pkgs/by-name/bo/boomer/package.nix | 43 ++++++++++++++++++++++++++++++
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/bo/boomer/lock.json
 create mode 100644 pkgs/by-name/bo/boomer/package.nix

diff --git a/pkgs/by-name/bo/boomer/lock.json b/pkgs/by-name/bo/boomer/lock.json
new file mode 100644
index 000000000000..814f10108528
--- /dev/null
+++ b/pkgs/by-name/bo/boomer/lock.json
@@ -0,0 +1,28 @@
+{
+  "depends": [
+    {
+      "method": "fetchzip",
+      "packages": [
+        "x11"
+      ],
+      "path": "/nix/store/8qaywzr8nzsiddjba77nhf75hzmxx0d9-source",
+      "ref": "1.2",
+      "rev": "29aca5e519ebf5d833f63a6a2769e62ec7bfb83a",
+      "sha256": "16npqgmi2qawjxaddj9ax15rfpdc7sqc37i2r5vg23lyr6znq4wc",
+      "srcDir": "",
+      "url": "https://github.com/nim-lang/x11/archive/29aca5e519ebf5d833f63a6a2769e62ec7bfb83a.tar.gz"
+    },
+    {
+      "method": "fetchzip",
+      "packages": [
+        "opengl"
+      ],
+      "path": "/nix/store/dvv6cgzl9xmax5rmjxnp5wrr08ibvjaw-source",
+      "ref": "1.2.9",
+      "rev": "8e2e098f82dc5eefd874488c37b5830233cd18f4",
+      "sha256": "01csz5bl4jiv7jx76k7izgknl7k73y2i9hd9s6brlhfqhq7cqxmz",
+      "srcDir": "src",
+      "url": "https://github.com/nim-lang/opengl/archive/8e2e098f82dc5eefd874488c37b5830233cd18f4.tar.gz"
+    }
+  ]
+}
diff --git a/pkgs/by-name/bo/boomer/package.nix b/pkgs/by-name/bo/boomer/package.nix
new file mode 100644
index 000000000000..b186c099e01c
--- /dev/null
+++ b/pkgs/by-name/bo/boomer/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildNimPackage,
+  fetchFromGitHub,
+  libxrandr,
+  libGL,
+}:
+
+buildNimPackage (finalAttrs: {
+  name = "boomer";
+  pname = "boomer";
+  version = "0-unstable-2024-02-08";
+
+  src = fetchFromGitHub {
+    owner = "tsoding";
+    repo = "boomer";
+    rev = "dfd4e1f5514e2a9d7c7a6429c1c0642c2021e792";
+    hash = "sha256-o65/VVxttriA5Qqt35lLKkWIZYS7T4VBBuYdAIGUmx8=";
+  };
+
+  lockFile = ./lock.json;
+
+  postFixup = ''
+    existing=$(patchelf --print-rpath $out/bin/boomer)
+    patchelf --set-rpath "$existing:${
+      lib.makeLibraryPath [
+        libxrandr
+        libGL
+      ]
+    }" $out/bin/boomer
+  '';
+
+  meta = {
+    description = "Zooming tool for X11 desktop";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      woynert
+    ];
+    mainProgram = "boomer";
+    homepage = "https://github.com/tsoding/boomer";
+  };
+})
