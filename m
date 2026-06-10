From: "Michael Barney, Jr" <mbarneyme@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aws-iam-language-server: init at 0.0.38
Date: Wed, 10 Jun 2026 19:05:41 +0000
Message-ID: <530479.patch.31487329adaa@nixpkgs.nixlore.dev>
In-Reply-To: <530479@nixpkgs.nixlore.dev>
References: <530479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530479/commits/31487329adaa38250d5b42cd4e95c4292b735bc5
X-GitHub-Login: mbarneyjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aw/aws-iam-language-server/package.nix    | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/aw/aws-iam-language-server/package.nix

diff --git a/pkgs/by-name/aw/aws-iam-language-server/package.nix b/pkgs/by-name/aw/aws-iam-language-server/package.nix
new file mode 100644
index 000000000000..5e12edc0b47e
--- /dev/null
+++ b/pkgs/by-name/aw/aws-iam-language-server/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "aws-iam-language-server";
+  version = "0.0.38";
+
+  src = fetchFromGitHub {
+    owner = "mbarneyjr";
+    repo = "aws-iam-language-server";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-GypV7Ey4ZVYJKszt2kX0xMH+V8LLYv6msDJIOeID4tk=";
+  };
+
+  npmDepsHash = "sha256-MvqbZR2GLCzmijCdGi4A58ZxbZjzCYom5uF/BT2iAKw=";
+
+  doCheck = true;
+  checkPhase = ''
+    npm test
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "AWS IAM Policy Language Server";
+    mainProgram = "aws-iam-language-server";
+    homepage = "https://github.com/mbarneyjr/aws-iam-language-server";
+    license = lib.licenses.mit;
+    platforms = with lib.platforms; linux ++ darwin;
+    maintainers = with lib.maintainers; [
+      mbarneyjr
+    ];
+  };
+})
