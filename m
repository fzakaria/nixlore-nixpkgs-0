From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libdng: init at 0.2.2
Date: Tue, 18 Nov 2025 17:59:42 +0000
Message-ID: <462954.patch.09aa4fc1cc71@nixpkgs.nixlore.dev>
In-Reply-To: <462954@nixpkgs.nixlore.dev>
References: <462954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462954/commits/09aa4fc1cc71dbe7c843edaaf5c429c273fa8055
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdng/package.nix | 51 ++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/li/libdng/package.nix

diff --git a/pkgs/by-name/li/libdng/package.nix b/pkgs/by-name/li/libdng/package.nix
new file mode 100644
index 000000000000..84560352eb36
--- /dev/null
+++ b/pkgs/by-name/li/libdng/package.nix
@@ -0,0 +1,51 @@
+{
+  fetchFromGitLab,
+  lib,
+  libpulseaudio,
+  libtiff,
+  meson,
+  ninja,
+  pkg-config,
+  scdoc,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libdng";
+  version = "0.2.2";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitLab {
+    owner = "megapixels-org";
+    repo = "libdng";
+    tag = finalAttrs.version;
+    hash = "sha256-2Kwz5K37I3HnnKePyY4nKYwnGHP09vr6IThiuKd3EfQ=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    scdoc
+  ];
+
+  buildInputs = [
+    libpulseaudio
+    libtiff
+  ];
+
+  doCheck = true;
+
+  meta = {
+    changelog = "https://gitlab.com/megapixels-org/libdng/-/tags/${finalAttrs.src.tag}";
+    description = "Interface library between libtiff and the world to make sure the output is valid DNG";
+    homepage = "https://gitlab.com/megapixels-org/libdng";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+    platforms = lib.platforms.linux;
+  };
+})
