From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adguardexporter: init at 1.3.0
Date: Sun, 29 Nov 2026 21:59:18 +0000
Message-ID: <595249.patch.d6aabf991e85@nixpkgs.nixlore.dev>
In-Reply-To: <595249@nixpkgs.nixlore.dev>
References: <595249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595249/commits/d6aabf991e857bc16ea63c05b4b7cac01522d340
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ad/adguardexporter/package.nix | 34 +++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ad/adguardexporter/package.nix

diff --git a/pkgs/by-name/ad/adguardexporter/package.nix b/pkgs/by-name/ad/adguardexporter/package.nix
new file mode 100644
index 000000000000..33c2ee01569b
--- /dev/null
+++ b/pkgs/by-name/ad/adguardexporter/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "adguardexporter";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "znandev";
+    repo = "adguardexporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0sta8lbN4BSPZbO2vxh2prx5JZZsckOThbojMLLJfkw=";
+  };
+
+  vendorHash = "sha256-daVQBj4MfFKwxEuX/PVdqDRKNXSQ0+/QQ5/1D/P6Rdo=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Prometheus exporter for AdGuard Home";
+    homepage = "https://github.com/znandev/adguardexporter";
+    changelog = "https://github.com/znandev/adguardexporter/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tioan ];
+    mainProgram = "adguardexporter";
+    platforms = lib.platforms.unix;
+  };
+})
