From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rido: init at 0.7.0
Date: Fri, 20 Mar 2026 10:33:35 +0000
Message-ID: <501576.patch.d2051d6e068d@nixpkgs.nixlore.dev>
In-Reply-To: <501576@nixpkgs.nixlore.dev>
References: <501576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501576/commits/d2051d6e068d1e8996ae4194b4a3c31126428c01
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rido/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ri/rido/package.nix

diff --git a/pkgs/by-name/ri/rido/package.nix b/pkgs/by-name/ri/rido/package.nix
new file mode 100644
index 000000000000..39dc324c8426
--- /dev/null
+++ b/pkgs/by-name/ri/rido/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rido";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "lj3954";
+    repo = "rido";
+    rev = "a731341207d5886b43322a0f5b46692ad9a2a739";
+    hash = "sha256-VQldNVyDoKCqfUVjuhZj4dOcmxUSK446XtpgDg6G0CY=";
+  };
+
+  cargoHash = "sha256-2bfODjw+JHrX8kHvr09+DGV1Ntvt9aacSdyVZlvQc/g=";
+
+  meta = {
+    description = "Fetch valid URLs and checksums of Microsoft Operating Systems";
+    homepage = "https://github.com/lj3954/rido";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "rido";
+    maintainers = with lib.maintainers; [ stv0g ];
+  };
+})
