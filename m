From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vpkmerge-cli: init at 0.30.1
Date: Wed, 13 May 2026 01:22:24 +0000
Message-ID: <519608.patch.f3b0b1dde682@nixpkgs.nixlore.dev>
In-Reply-To: <519608@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608/commits/f3b0b1dde6829845f412921c5140deb0bcef8b47
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: gegnep <96670443+gegnep@users.noreply.github.com>
---
 pkgs/by-name/vp/vpkmerge-cli/package.nix | 38 ++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/vp/vpkmerge-cli/package.nix

diff --git a/pkgs/by-name/vp/vpkmerge-cli/package.nix b/pkgs/by-name/vp/vpkmerge-cli/package.nix
new file mode 100644
index 000000000000..eec2166008b3
--- /dev/null
+++ b/pkgs/by-name/vp/vpkmerge-cli/package.nix
@@ -0,0 +1,38 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "vpkmerge-cli";
+  version = "0.30.1";
+
+  src = fetchFromGitHub {
+    owner = "Slush97";
+    repo = "vpkmerge";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mPMSHBLE3BROnTUis7d+7v0tc2BpOx9nHOVGmjJXRx4=";
+  };
+
+  cargoHash = "sha256-vq9DZJPa/nCR3RszyLWtylG73cDoIrB9jXFpb+6supw=";
+
+  buildAndTestSubdir = "vpkmerge-cli";
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Command-line tool to combine and split Valve Pak (VPK) files";
+    homepage = "https://github.com/Slush97/vpkmerge";
+    license = lib.licenses.mit;
+    mainProgram = "vpkmerge";
+    maintainers = with lib.maintainers; [
+      justdeeevin
+      gegnep
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
