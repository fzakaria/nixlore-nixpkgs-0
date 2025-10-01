From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtkclient: Init at 2.0.1/HEAD
Date: Wed, 01 Oct 2025 19:52:51 +0000
Message-ID: <447819.patch.6814394537d6@nixpkgs.nixlore.dev>
In-Reply-To: <447819@nixpkgs.nixlore.dev>
References: <447819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447819/commits/6814394537d60587b6d57250fe693275faf63f36
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds `mtkclient` at v2.0.1, but the `src` is at the latest Git
HEAD, due to needing a release after v2.0.1 to fix `pyproject.toml`.

It's not ideal, but once a new release is made, I'll push a PR to bump
the version and src tag/hash.
---
 pkgs/by-name/mt/mtkclient/package.nix | 61 +++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/mt/mtkclient/package.nix

diff --git a/pkgs/by-name/mt/mtkclient/package.nix b/pkgs/by-name/mt/mtkclient/package.nix
new file mode 100644
index 000000000000..919f584e1e9c
--- /dev/null
+++ b/pkgs/by-name/mt/mtkclient/package.nix
@@ -0,0 +1,61 @@
+{
+  fetchFromGitHub,
+  fuse,
+  lib,
+  libusb1,
+  python3Packages,
+  ...
+}:
+python3Packages.buildPythonApplication {
+  name = "mtkclient";
+  version = "2.0.1";
+  pyproject = true;
+
+  build-system = with python3Packages; [ hatchling ];
+
+  src = fetchFromGitHub {
+    owner = "bkerler";
+    repo = "mtkclient";
+    rev = "399b3a1c25e73ddf4951f12efd20f7254ee04a39";
+    hash = "sha256-XNPYeVhp5P+zQdumS9IzlUd5+WebL56qcgs10WS2/LY=";
+  };
+
+  buildInputs = [
+    libusb1
+    fuse
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    wheel
+    setuptools
+    pyusb
+    pycryptodome
+    pycryptodomex
+    colorama
+    shiboken6
+    pyside6
+    mock
+    pyserial
+    flake8
+    keystone-engine
+    capstone
+    unicorn
+    keystone-engine
+    fusepy
+  ];
+
+  postInstall = ''
+    mkdir -p $out/lib/udev/rules.d
+    cp $src/mtkclient/Setup/Linux/*.rules $out/lib/udev/rules.d
+    ln -s $out/bin/mtk $out/bin/mtkclient
+  '';
+
+  meta = {
+    description = "MTK reverse engineering and flash tool.";
+    homepage = "https://github.com/bkerler/mtkclient";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "mtk";
+    maintainers = with lib.maintainers; [ shymega ];
+    platforms = lib.platforms.linux;
+  };
+}
