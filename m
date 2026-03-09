From: "Paul Menhart" <paul@menhart.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbomqs: init at 2.1.3
Date: Mon, 09 Mar 2026 12:51:17 +0000
Message-ID: <498215.patch.58a6bdf9abd7@nixpkgs.nixlore.dev>
In-Reply-To: <498215@nixpkgs.nixlore.dev>
References: <498215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498215/commits/58a6bdf9abd74ebcff9987de771ed4c7f4fdbb6e
X-GitHub-Login: punsii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbomqs/package.nix | 40 ++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/sb/sbomqs/package.nix

diff --git a/pkgs/by-name/sb/sbomqs/package.nix b/pkgs/by-name/sb/sbomqs/package.nix
new file mode 100644
index 000000000000..a19f8c84aa7d
--- /dev/null
+++ b/pkgs/by-name/sb/sbomqs/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "sbomqs";
+  version = "2.1.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "interlynk-io";
+    repo = "sbomqs";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-I3KxHXcAqLD94/pt2aE/V21xIN5OBVkVp5LWeIuf+iA=";
+  };
+
+  vendorHash = "sha256-yEIY5qaXiT1TNoj/t3S0CG8SR5dMr/uDEFfgdoLdSSs=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X sigs.k8s.io/release-utils/version.gitVersion=v${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  meta = with lib; {
+    description = "A comprehensive SBOM quality and compliance tool";
+    homepage = "https://github.com/interlynk-io/sbomqs";
+    license = licenses.asl20;
+    maintainers = [ ];
+    mainProgram = "sbomqs";
+  };
+})
