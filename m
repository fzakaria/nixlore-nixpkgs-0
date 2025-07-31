From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] crush: init at 0.1.10
Date: Thu, 31 Jul 2025 19:33:30 +0000
Message-ID: <429934.patch.f5006bc4a6d5@nixpkgs.nixlore.dev>
In-Reply-To: <429934@nixpkgs.nixlore.dev>
References: <429934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429934/commits/f5006bc4a6d5e069456fbd781317f7c16465fe8c
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crush/package.nix | 37 +++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/cr/crush/package.nix

diff --git a/pkgs/by-name/cr/crush/package.nix b/pkgs/by-name/cr/crush/package.nix
new file mode 100644
index 000000000000..72ef566a59bb
--- /dev/null
+++ b/pkgs/by-name/cr/crush/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "crush";
+  version = "0.1.10";
+
+  src = fetchFromGitHub {
+    owner = "charmbracelet";
+    repo = "crush";
+    rev = "v${version}";
+    hash = "sha256-XHdudkll+NUksT+Rdvx3M8SKDpgx4z7M14gIWAY6/hI=";
+  };
+
+  vendorHash = "sha256-P+2m3RogxqSo53vGXxLO4sLF5EVsG66WJw3Bb9+rvT8=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/charmbracelet/crush/internal/version.Version=${version}"
+  ];
+
+  # doCheck = false;
+  checkFlags = [ "-skip=TestMain" ];
+
+  meta = {
+    description = "The glamourous AI coding agent for your favourite terminal";
+    homepage = "https://github.com/charmbracelet/crush";
+    changelog = "https://github.com/charmbracelet/crush/releases/tag/v${version}";
+    license = lib.licenses.fsl11Mit;
+    maintainers = with lib.maintainers; [ kiara ];
+    mainProgram = "crush";
+  };
+}
