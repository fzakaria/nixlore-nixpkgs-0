From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/89] bangr: init at 1.6.2
Date: Wed, 04 Mar 2026 22:28:36 +0000
Message-ID: <496714.patch.13b59e144f21@nixpkgs.nixlore.dev>
In-Reply-To: <496714@nixpkgs.nixlore.dev>
References: <496714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496714/commits/13b59e144f212b0090806b4f559d50e68c734c88
X-GitHub-Login: maxcabrajac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bangr/package.nix | 41 +++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ba/bangr/package.nix

diff --git a/pkgs/by-name/ba/bangr/package.nix b/pkgs/by-name/ba/bangr/package.nix
new file mode 100644
index 000000000000..1b04bfae18e5
--- /dev/null
+++ b/pkgs/by-name/ba/bangr/package.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  libx11,
+  cairo,
+  lv2,
+  libsndfile,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bangr";
+  version = "1.6.2";
+
+  src = fetchFromGitHub {
+    owner = "sjaehn";
+    repo = "BAngr";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    sha256 = "sha256-tit0lF/LqHu3eAtkJj4lo3FfvArOy56JqjtxrzCLJdo=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    libx11
+    cairo
+    lv2
+    libsndfile
+  ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    homepage = "https://github.com/sjaehn/BAngr";
+    description = "Multi-dimensional dynamically distorted staggered multi-bandpass LV2 plugin";
+    maintainers = [ lib.maintainers.magnetophon ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Plus;
+  };
+})
