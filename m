From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _81voltd: init at 1.2.0
Date: Sun, 26 Jul 2026 14:12:42 +0000
Message-ID: <545961.patch.666d97817e15@nixpkgs.nixlore.dev>
In-Reply-To: <545961@nixpkgs.nixlore.dev>
References: <545961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545961/commits/666d97817e15381b4ef2ca5eefa200e346cfee17
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_8/_81voltd/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/_8/_81voltd/package.nix

diff --git a/pkgs/by-name/_8/_81voltd/package.nix b/pkgs/by-name/_8/_81voltd/package.nix
new file mode 100644
index 000000000000..aa8e50a2628e
--- /dev/null
+++ b/pkgs/by-name/_8/_81voltd/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  nix-update-script,
+  modemmanager,
+  glib,
+  libqmi,
+  qrtr,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "81voltd";
+  version = "1.2.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.postmarketos.org";
+    owner = "modem";
+    repo = "81voltd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4Pezn0nuaN5HRyh9WrazS6lKpX3SyAfZcPdck21st7I=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    modemmanager
+    glib
+    libqmi
+    qrtr
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Server-side implementation of the QMI IMS Data service";
+    homepage = "https://gitlab.postmarketos.org/modem/81voltd";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    mainProgram = "81voltd";
+    platforms = lib.platforms.linux;
+  };
+})
