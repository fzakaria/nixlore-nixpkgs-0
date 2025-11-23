From: "Evelyn Chance" <6444703+drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-config-inspect: init at 0-unstable-2025-08-28
Date: Sun, 23 Nov 2025 19:21:20 +0000
Message-ID: <464352.patch.9e9d21de59d2@nixpkgs.nixlore.dev>
In-Reply-To: <464352@nixpkgs.nixlore.dev>
References: <464352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464352/commits/9e9d21de59d2e286b5401fa7bc9a00e885aa117c
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../te/terraform-config-inspect/package.nix   | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/te/terraform-config-inspect/package.nix

diff --git a/pkgs/by-name/te/terraform-config-inspect/package.nix b/pkgs/by-name/te/terraform-config-inspect/package.nix
new file mode 100644
index 000000000000..bc9f140fb378
--- /dev/null
+++ b/pkgs/by-name/te/terraform-config-inspect/package.nix
@@ -0,0 +1,30 @@
+{
+  pkgs,
+  buildGoModule,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule {
+  pname = "terraform-config-inspect";
+  version = "0-unstable-2025-08-28";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "terraform-config-inspect";
+    rev = "225c06ed5fd99341e37f199aed9c91e829c14be1";
+    hash = "sha256-3zl2rGij/DBwFOKCLQIkadgKhHYOA+e7v5qrU2qbd+g=";
+  };
+
+  vendorHash = "sha256-iYrSk9JqxvhYSJuSv/nhZep41gRr644ZzGFWXMGQgyc=";
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    mainProgram = "terraform-config-inspect";
+    description = "CLI for shallow inspection of Terraform configurations";
+    homepage = "https://github.com/hashicorp/terraform-config-inspect";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ drakon64 ];
+  };
+}
