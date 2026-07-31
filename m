From: "Oli" <oli@olillin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lumux: init at 0.6.2
Date: Fri, 31 Jul 2026 20:51:29 +0000
Message-ID: <547898.patch.117af8f17ef2@nixpkgs.nixlore.dev>
In-Reply-To: <547898@nixpkgs.nixlore.dev>
References: <547898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547898/commits/117af8f17ef24adfe5f258e514616b1072b9f48f
X-GitHub-Login: olillin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lumux/package.nix | 63 +++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/lu/lumux/package.nix

diff --git a/pkgs/by-name/lu/lumux/package.nix b/pkgs/by-name/lu/lumux/package.nix
new file mode 100644
index 000000000000..f2154da0df9b
--- /dev/null
+++ b/pkgs/by-name/lu/lumux/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+  gobject-introspection,
+  wrapGAppsHook4,
+  gst_all_1,
+  libadwaita,
+  pipewire,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "lumux";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "enginkirmaci";
+    repo = "lumux";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-LBRuYdKe8Jqewac1KRbKBSr1KVoFQEvKnJ3YRVyTZ1E=";
+  };
+
+  pyproject = true;
+  build-system = [ python3Packages.setuptools ];
+
+  nativeBuildInputs = [
+    gobject-introspection
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    libadwaita
+    pipewire # pipewiresrc
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    pygobject3
+    zeroconf
+    urllib3
+    numpy
+    pillow
+    requests
+    pydbus
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Philips Hue Sync for Linux on Wayland";
+    homepage = "https://github.com/enginkirmaci/lumux";
+    mainProgram = "lumux";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    longDescription = "Real-time ambient lighting synchronization for Philips Hue lights on Linux (Wayland) using a GTK4/Adwaita interface";
+    maintainers = with lib.maintainers; [ olillin ];
+  };
+})
