From: "Justin Suess" <utilityemal77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] semcode: init at 0.1.1
Date: Tue, 12 May 2026 15:13:21 +0000
Message-ID: <519458.patch.d8d27afe4cb1@nixpkgs.nixlore.dev>
In-Reply-To: <519458@nixpkgs.nixlore.dev>
References: <519458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519458/commits/d8d27afe4cb12c3fb2c93992ab873874dc22c514
X-GitHub-Login: RazeLighter777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semcode is a semantic code search tool. It's used heavily in kernel
development workflows, including the popular Sashiko kernel AI review
program. The upstream is actively maintained.

Signed-off-by: Justin Suess <utilityemal77@gmail.com>
---
 pkgs/by-name/se/semcode/package.nix | 49 +++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/se/semcode/package.nix

diff --git a/pkgs/by-name/se/semcode/package.nix b/pkgs/by-name/se/semcode/package.nix
new file mode 100644
index 000000000000..0beed5b530a1
--- /dev/null
+++ b/pkgs/by-name/se/semcode/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  protobuf,
+  protobufc,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "semcode";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "facebookexperimental";
+    repo = "semcode";
+    tag = finalAttrs.version;
+    hash = "sha256-nkb4a+H11gzMGz0zBAH+G77zE+oDl9elTu+bfYmIz9k=";
+  };
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+  checkFlags = [
+    # git test requires network connectivity
+    "--skip=git"
+  ];
+  buildInputs = [
+    openssl
+    protobufc
+  ];
+  __structuredAttrs = true;
+  cargoHash = "sha256-xOIaoOaHWYhV9z3IoIAfAaRd+AbVBuX8VKomfuFN2QM=";
+  meta = {
+    description = "Semantic code search tool for C/C++ codebases";
+    homepage = "https://github.com/facebookexperimental/semcode";
+    changelog = "https://github.com/facebookexperimental/semcode/releases/tag/${finalAttrs.version}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      razelighter777
+    ];
+    mainProgram = "semcode";
+    platforms = lib.platforms.all;
+  };
+})
