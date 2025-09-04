From: "Manu [tennox]" <tennox+git@txlab.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] render-cli: init at 2.1.5
Date: Thu, 04 Sep 2025 16:06:32 +0000
Message-ID: <440196.patch.a50bfb2d1694@nixpkgs.nixlore.dev>
In-Reply-To: <440196@nixpkgs.nixlore.dev>
References: <440196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440196/commits/a50bfb2d16940bd1d626ef76d5691df6f76e6c33
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Official CLI for Render cloud platform. Provides command-line interface for managing services, datastores, and environments on Render.

Features:
- Service and datastore management
- Deploy management and logs viewing
- Interactive and non-interactive modes
- SSH and database connection utilities
---
 pkgs/by-name/re/render-cli/package.nix | 47 ++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/re/render-cli/package.nix

diff --git a/pkgs/by-name/re/render-cli/package.nix b/pkgs/by-name/re/render-cli/package.nix
new file mode 100644
index 000000000000..6c74f372d3a6
--- /dev/null
+++ b/pkgs/by-name/re/render-cli/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "render-cli";
+  version = "2.1.5";
+
+  src = fetchFromGitHub {
+    owner = "render-oss";
+    repo = "cli";
+    rev = "v${version}";
+    hash = "sha256-SvWU88VwTLYUmVfG5/qs7jazIX7hjV4x+6ZT/7ZBKuQ=";
+  };
+
+  vendorHash = "sha256-BExwkK0EKR0Mtk+bphPD3/4iyAnj942gkGWWTYUIceU=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/render-oss/cli/pkg/cfg.Version=${version}"
+  ];
+
+  # Skip network-dependent tests that fail in sandbox
+  checkFlags = [
+    "-skip"
+    "TestE2E|TestClient_NewVersionAvailable"
+  ];
+
+  doCheck = true;
+
+  postInstall = ''
+    mv $out/bin/{cli,render}
+  '';
+
+  meta = {
+    description = "Official CLI for Render cloud platform";
+    homepage = "https://github.com/render-oss/cli";
+    changelog = "https://github.com/render-oss/cli/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ tennox ];
+    mainProgram = "render";
+    platforms = lib.platforms.unix;
+  };
+}
