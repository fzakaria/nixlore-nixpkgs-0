From: "stephen" <steveoncaffeine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] z13ctl: init at 1.1.6
Date: Thu, 07 May 2026 04:22:03 +0000
Message-ID: <517531.patch.6889d0f828d1@nixpkgs.nixlore.dev>
In-Reply-To: <517531@nixpkgs.nixlore.dev>
References: <517531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517531/commits/6889d0f828d1d5089c4bff71e0e144fd01ca34f0
X-GitHub-Login: badheuristic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z1/z13ctl/package.nix | 46 ++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/z1/z13ctl/package.nix

diff --git a/pkgs/by-name/z1/z13ctl/package.nix b/pkgs/by-name/z1/z13ctl/package.nix
new file mode 100644
index 000000000000..16a6dc1cb9eb
--- /dev/null
+++ b/pkgs/by-name/z1/z13ctl/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "z13ctl";
+  version = "1.1.6";
+
+  src = fetchFromGitHub {
+    owner = "dahui";
+    repo = "z13ctl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-21mdAzbw8JISDLG7iSEI4VCephDTtbioN0/RRxvCLR8=";
+  };
+
+  vendorHash = "sha256-ftkcianIR36PNAoMOVuk4lUr7goWUcHhjyNseUraJU0=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/dahui/z13ctl/cmd.Version=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Utility for ASUS ROG Flow Z13 (2025)";
+    homepage = "https://github.com/dahui/z13ctl";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    mainProgram = "z13ctl";
+    maintainers = with lib.maintainers; [ badheuristic ];
+  };
+})
