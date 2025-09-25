From: "Jorrit van der Heide" <jorrit@bw20.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] irmago: init at 0.19.0
Date: Thu, 25 Sep 2025 07:32:04 +0000
Message-ID: <445965.patch.58a1559ccd17@nixpkgs.nixlore.dev>
In-Reply-To: <445965@nixpkgs.nixlore.dev>
References: <445965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445965/commits/58a1559ccd176b55f1fa59d1119698519c7df96d
X-GitHub-Login: jorritvanderheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irmago/package.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ir/irmago/package.nix

diff --git a/pkgs/by-name/ir/irmago/package.nix b/pkgs/by-name/ir/irmago/package.nix
new file mode 100644
index 000000000000..e414da9b14e2
--- /dev/null
+++ b/pkgs/by-name/ir/irmago/package.nix
@@ -0,0 +1,31 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule rec {
+  pname = "irmago";
+  version = "0.19.0";
+
+  src = fetchFromGitHub {
+    owner = "privacybydesign";
+    repo = "irmago";
+    tag = "v${version}";
+    hash = "sha256-KhTaxMCoc9e6aJcGZ0bz4438ln4qky8Xr07UVmHiv7s=";
+  };
+
+  vendorHash = "sha256-JUwzhngYf50PhknAladHrO/67z9UmLpr5f9LeLX5fI4=";
+
+  subPackages = [ "irma" ];
+
+  meta = {
+    changelog = "https://github.com/privacybydesign/irmago/releases/tag/${src.tag}";
+    description = "IRMA CLI and server implementation in Go for privacy-preserving attribute issuance and verification";
+    homepage = "https://docs.yivi.app/irma-cli";
+    license = lib.licenses.asl20;
+    mainProgram = "irmago";
+    maintainers = with lib.maintainers; [
+      jorritvanderheide
+    ];
+  };
+}
