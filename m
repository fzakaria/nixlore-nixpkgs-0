From: "WoutFontaine" <WoutFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] fluxer-bin: init at 0.0.8
Date: Sun, 15 Feb 2026 02:53:17 +0000
Message-ID: <490554.patch.c6200704e22c@nixpkgs.nixlore.dev>
In-Reply-To: <490554@nixpkgs.nixlore.dev>
References: <490554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490554/commits/c6200704e22ca15145dcd1841412c683edbca71e
X-GitHub-Login: WoutFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  5 +++++
 pkgs/by-name/fl/fluxer-bin/package.nix | 28 ++++++++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/fl/fluxer-bin/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ddd4fd41604f..57e30905130a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28789,6 +28789,11 @@
     githubId = 28888242;
     name = "WORLDofPEACE";
   };
+  WoutFontaine = {
+    name = "Wout Fontaine";
+    github = "WoutFontaine";
+    githubId = 123456;
+  };
   WoutSwinkels = {
     name = "Wout Swinkels";
     email = "nixpkgs@woutswinkels.com";
diff --git a/pkgs/by-name/fl/fluxer-bin/package.nix b/pkgs/by-name/fl/fluxer-bin/package.nix
new file mode 100644
index 000000000000..82d6680bc26c
--- /dev/null
+++ b/pkgs/by-name/fl/fluxer-bin/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+}:
+
+let
+  pname = "fluxer-bin";
+  version = "0.0.8";
+
+  src = fetchurl {
+    url = "https://api.fluxer.app/dl/desktop/stable/linux/x64/fluxer-stable-${version}-x86_64.AppImage";
+    hash = "sha256-GdoBK+Z/d2quEIY8INM4IQy5tzzIBBM+3CgJXQn0qAw=";
+  };
+in
+
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  meta = with lib; {
+    description = "Fluxer desktop client";
+    homepage = "https://fluxer.app";
+    license = licenses.agpl3Only;
+    platforms = platforms.linux;
+    mainProgram = "fluxer-bin";
+    maintainers = with maintainers; [ ];
+  };
+}
