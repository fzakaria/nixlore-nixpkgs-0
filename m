From: "Artur Sannikov" <git-sign@asannikov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phredsort: init at 1.4.0
Date: Sun, 07 Jun 2026 20:10:48 +0000
Message-ID: <529242.patch.724cd24c68ad@nixpkgs.nixlore.dev>
In-Reply-To: <529242@nixpkgs.nixlore.dev>
References: <529242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529242/commits/724cd24c68adf5c947b0fa1fd2baf8c303302e95
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phredsort/package.nix | 32 +++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ph/phredsort/package.nix

diff --git a/pkgs/by-name/ph/phredsort/package.nix b/pkgs/by-name/ph/phredsort/package.nix
new file mode 100644
index 000000000000..b05740e44083
--- /dev/null
+++ b/pkgs/by-name/ph/phredsort/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule (finalAttrs: {
+  pname = "phredsort";
+  version = "1.4.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vmikk";
+    repo = "phredsort";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-kZzEfX+1fBZS5vLV4qfAF5mJh9/ev+I6lRTR2B1dCMc=";
+  };
+
+  vendorHash = "sha256-ntOZAr78luezOJftbveq4X4GOr+6DUe3oxE610C5ORs=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "CLI tool for sorting sequences in a FASTQ file by their quality scores";
+    homepage = "https://github.com/vmikk/phredsort";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ artur-sannikov ];
+  };
+})
