From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] img4lib: init at 0-unstable-2021-11-28
Date: Fri, 22 Aug 2025 10:24:20 +0000
Message-ID: <435847.patch.17a789092c0d@nixpkgs.nixlore.dev>
In-Reply-To: <435847@nixpkgs.nixlore.dev>
References: <435847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435847/commits/17a789092c0d6367fe779f716bd87e7f8d450fe8
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/img4lib/package.nix | 49 +++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/im/img4lib/package.nix

diff --git a/pkgs/by-name/im/img4lib/package.nix b/pkgs/by-name/im/img4lib/package.nix
new file mode 100644
index 000000000000..6e66b62d5103
--- /dev/null
+++ b/pkgs/by-name/im/img4lib/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  lzfse,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "img4lib";
+  version = "0-unstable-2021-11-28";
+
+  src = fetchFromGitHub {
+    owner = "xerub";
+    repo = "img4lib";
+    rev = "69772c72f3c08f021ec9fa4c386f2b3df60a38b7";
+    hash = "sha256-xCWovBJ9cxT17u1uo+aUQnxDoYFQXYy9Qer0mD45aOU=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    lzfse
+    openssl
+  ];
+
+  installPhase = "
+    runHook preInstall
+
+    install -Dm755 img4 $out/bin/img4
+
+    runHook postInstall
+  ";
+
+  strictDeps = true;
+
+  meta = {
+    description = "Library and tool for parsing, manipulating, and patching Apple .img4 container files";
+    homepage = "https://github.com/xerub/img4lib";
+    # No licensing information available
+    # https://github.com/xerub/img4lib/issues/14
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ onny ];
+    mainProgram = "img4";
+  };
+})
