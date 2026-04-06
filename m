From: "Zach Thieme" <zach@techsage.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] grove: init at 0.13.0
Date: Mon, 06 Apr 2026 03:30:27 +0000
Message-ID: <507161.patch.7e4cf2b6ada6@nixpkgs.nixlore.dev>
In-Reply-To: <507161@nixpkgs.nixlore.dev>
References: <507161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507161/commits/7e4cf2b6ada64e5b506a8f18f90dafa8749e0c60
X-GitHub-Login: zachthieme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interactive web-based org chart planner with CSV/XLSX import and drag-and-drop editing.

https://github.com/zachthieme/grove
---
 pkgs/by-name/gr/grove/package.nix | 56 +++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/gr/grove/package.nix

diff --git a/pkgs/by-name/gr/grove/package.nix b/pkgs/by-name/gr/grove/package.nix
new file mode 100644
index 000000000000..2416ee1c4654
--- /dev/null
+++ b/pkgs/by-name/gr/grove/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildGoModule,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+let
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "zachthieme";
+    repo = "grove";
+    tag = "v${version}";
+    hash = "sha256-EgAsgV4LrnvWMvfElkzDERv9Ih0E7ALBMoqFZH0IGcY=";
+  };
+
+  frontend = buildNpmPackage {
+    pname = "grove-frontend";
+    inherit version src;
+
+    sourceRoot = "${src.name}/web";
+
+    npmDepsHash = "sha256-b2B6e2nW0tzrNCMGgUOoVNOP3umLh86viHKQ8OPMd44=";
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out
+      cp -r dist/* $out/
+      runHook postInstall
+    '';
+  };
+in
+buildGoModule {
+  pname = "grove";
+  inherit version src;
+
+  vendorHash = "sha256-s5odRE+tm4K7dEDJVKVF/3882c6dCygOldJCMqt0wNM=";
+
+  preBuild = ''
+    mkdir -p web/dist
+    cp -r ${frontend}/* web/dist/
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Interactive web-based org chart planner with CSV/XLSX import and drag-and-drop editing";
+    homepage = "https://github.com/zachthieme/grove";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "grove";
+  };
+}
