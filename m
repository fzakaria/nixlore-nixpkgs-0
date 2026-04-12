From: "Zach Thieme" <zach@techsage.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grove: init at 0.13.1
Date: Sun, 12 Apr 2026 00:42:12 +0000
Message-ID: <509142.patch.eaa0500ee861@nixpkgs.nixlore.dev>
In-Reply-To: <509142@nixpkgs.nixlore.dev>
References: <509142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509142/commits/eaa0500ee861b8bbc3c9b2d5d6ff9fc503f53b1d
X-GitHub-Login: zachthieme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interactive web-based org chart planner with CSV/XLSX import and
drag-and-drop editing. Go backend with embedded React frontend.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/gr/grove/package.nix | 55 +++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/gr/grove/package.nix

diff --git a/pkgs/by-name/gr/grove/package.nix b/pkgs/by-name/gr/grove/package.nix
new file mode 100644
index 000000000000..5b088ba61920
--- /dev/null
+++ b/pkgs/by-name/gr/grove/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildGoModule,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "grove";
+  version = "0.13.1";
+
+  src = fetchFromGitHub {
+    owner = "zachthieme";
+    repo = "grove";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-O2PIgKkFTOg84WYNvNWcgtkjZprQV8dWmuCCFz61gns=";
+  };
+
+  vendorHash = "sha256-s5odRE+tm4K7dEDJVKVF/3882c6dCygOldJCMqt0wNM=";
+
+  frontend = buildNpmPackage {
+    pname = "grove-frontend";
+    inherit (finalAttrs) src version;
+
+    sourceRoot = "${finalAttrs.src.name}/web";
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
+
+  preBuild = ''
+    mkdir -p web/dist
+    cp -r ${finalAttrs.frontend}/* web/dist/
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/zachthieme/grove/cmd.version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Interactive web-based org chart planner with CSV/XLSX import and drag-and-drop editing";
+    homepage = "https://github.com/zachthieme/grove";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ zachthieme ];
+    mainProgram = "grove";
+  };
+})
