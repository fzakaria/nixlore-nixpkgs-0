From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libmeshb: init at 7.80
Date: Tue, 03 Mar 2026 14:47:52 +0000
Message-ID: <496232.patch.9eeb9b523820@nixpkgs.nixlore.dev>
In-Reply-To: <496232@nixpkgs.nixlore.dev>
References: <496232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496232/commits/9eeb9b523820fac10063ccaeb4948b65f979597e
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmeshb/package.nix | 35 ++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/li/libmeshb/package.nix

diff --git a/pkgs/by-name/li/libmeshb/package.nix b/pkgs/by-name/li/libmeshb/package.nix
new file mode 100644
index 000000000000..c69f5c285db1
--- /dev/null
+++ b/pkgs/by-name/li/libmeshb/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gfortran,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libmeshb";
+  version = "7.80";
+
+  src = fetchFromGitHub {
+    owner = "LoicMarechal";
+    repo = "libMeshb";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-nkQ7Lq0rUCbqaWq6GkHejDqWFa21/pGBLZg93LSVvjc=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    gfortran
+  ];
+
+  meta = {
+    description = "A library to handle the *.meshb file format.";
+    homepage = "https://github.com/LoicMarechal/libMeshb";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ tmarkus ];
+  };
+})
