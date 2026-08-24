From: "Luca Ruperto" <lukelr2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoomer: init at 0.0.1
Date: Mon, 24 Aug 2026 12:37:48 +0000
Message-ID: <556054.patch.1a6c24497c61@nixpkgs.nixlore.dev>
In-Reply-To: <556054@nixpkgs.nixlore.dev>
References: <556054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556054/commits/1a6c24497c6131a681f517affc4d13abedd51109
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoomer/lock.json   | 28 ++++++++++++++
 pkgs/by-name/zo/zoomer/package.nix | 61 ++++++++++++++++++++++++++++++
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/zo/zoomer/lock.json
 create mode 100644 pkgs/by-name/zo/zoomer/package.nix

diff --git a/pkgs/by-name/zo/zoomer/lock.json b/pkgs/by-name/zo/zoomer/lock.json
new file mode 100644
index 000000000000..814f10108528
--- /dev/null
+++ b/pkgs/by-name/zo/zoomer/lock.json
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
diff --git a/pkgs/by-name/zo/zoomer/package.nix b/pkgs/by-name/zo/zoomer/package.nix
new file mode 100644
index 000000000000..2b6be732cb67
--- /dev/null
+++ b/pkgs/by-name/zo/zoomer/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildNimPackage,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  wayland,
+  wayland-protocols,
+  libGL,
+  grim,
+  nix-update-script,
+}:
+
+buildNimPackage (finalAttrs: {
+  pname = "zoomer";
+  version = "0.0.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "cxinu";
+    repo = "zoomer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oYDTvqUDw1UwzINQl32xQEUN8anZs3TbJ5qHvgC1k6k=";
+  };
+
+  lockFile = ./lock.json;
+
+  nimbleFile = "boomer.nimble";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    libGL
+  ];
+
+  nimFlags = [ "-d:wayland" ];
+
+  postInstall = ''
+    wrapProgram $out/bin/boomer \
+      --prefix PATH : ${lib.makeBinPath [ grim ]}
+    ln -s boomer $out/bin/zoomer
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Boomer but for Zoomers, zooming application for Linux with Wayland support";
+    homepage = "https://github.com/cxinu/zoomer";
+    changelog = "https://github.com/cxinu/zoomer/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.lnk3 ];
+    mainProgram = "boomer";
+    platforms = lib.platforms.linux;
+  };
+})
