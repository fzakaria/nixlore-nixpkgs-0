From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warmup-s3-archives: init at 1.0.0
Date: Sun, 22 Feb 2026 08:31:18 +0000
Message-ID: <492973.patch.e70b3fd99c31@nixpkgs.nixlore.dev>
In-Reply-To: <492973@nixpkgs.nixlore.dev>
References: <492973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492973/commits/e70b3fd99c31ab43ac51ba6d102049a8ff721ba2
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/wa/warmup-s3-archives/package.nix | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/wa/warmup-s3-archives/package.nix

diff --git a/pkgs/by-name/wa/warmup-s3-archives/package.nix b/pkgs/by-name/wa/warmup-s3-archives/package.nix
new file mode 100644
index 000000000000..eb936ee9541b
--- /dev/null
+++ b/pkgs/by-name/wa/warmup-s3-archives/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  rustPlatform,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "warmup-s3-archives";
+  version = "1.0.0";
+
+  src = fetchFromGitLab {
+    owner = "philipmw";
+    repo = "warmup-s3-archives";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TJluuylxxFc66NidXCHxZdQN2VNv2QjFodUDXIQolZQ=";
+  };
+
+  cargoHash = "sha256-cPjjSYDsMsZO3Wj9wbAhSACbJGDINrE70cj+Lj4QYQE=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://gitlab.com/philipmw/warmup-s3-archives";
+    changelog = "https://gitlab.com/philipmw/warmup-s3-archives/-/releases/v${finalAttrs.version}";
+    description = "A warmup program that facilitates restoring archived objects from Amazon S3 Glacier storage classes";
+    mainProgram = "warmup-s3-archives";
+    platforms = lib.platforms.all;
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.pmw ];
+  };
+})
