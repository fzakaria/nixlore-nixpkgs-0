From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] qbootctl: init at 0.2.2
Date: Fri, 14 Nov 2025 19:52:07 +0000
Message-ID: <461679.patch.d3e6a340d967@nixpkgs.nixlore.dev>
In-Reply-To: <461679@nixpkgs.nixlore.dev>
References: <461679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461679/commits/d3e6a340d967260efae964e95b2f36cbfb9dd5e2
X-GitHub-Login: szlend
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
