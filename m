From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbootctl: init at 0.2.2
Date: Wed, 12 Nov 2025 03:51:00 +0000
Message-ID: <460844.patch.d3e6a340d967@nixpkgs.nixlore.dev>
In-Reply-To: <460844@nixpkgs.nixlore.dev>
References: <460844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460844/commits/d3e6a340d967260efae964e95b2f36cbfb9dd5e2
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbootctl/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/qb/qbootctl/package.nix

diff --git a/pkgs/by-name/qb/qbootctl/package.nix b/pkgs/by-name/qb/qbootctl/package.nix
new file mode 100644
index 000000000000..d7f8607fb5c0
--- /dev/null
+++ b/pkgs/by-name/qb/qbootctl/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  linuxHeaders,
+  meson,
+  ninja,
+  nix-update-script,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qbootctl";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "linux-msm";
+    repo = "qbootctl";
+    tag = finalAttrs.version;
+    hash = "sha256-lpDCU9RJ4pK/qX4dEFfOCEdsF7l4Z/J8wzWMD4orFQY=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    linuxHeaders
+  ];
+
+  CFLAGS = [ "-I${linuxHeaders}/include" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/linux-msm/qbootctl";
+    description = "Qualcomm bootctl HAL for Linux";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ numinit ];
+    platforms = lib.platforms.linux;
+    mainProgram = "qbootctl";
+  };
+})
