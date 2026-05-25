From: "port22exposed" <scm@port22.exposed>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libeconf: init at 0.8.3
Date: Mon, 25 May 2026 20:15:06 +0000
Message-ID: <524170.patch.fdcfbd895c5d@nixpkgs.nixlore.dev>
In-Reply-To: <524170@nixpkgs.nixlore.dev>
References: <524170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524170/commits/fdcfbd895c5d2770b7568c49fa80cf4462f7b3e5
X-GitHub-Login: port22exposed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libeconf/package.nix | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/li/libeconf/package.nix

diff --git a/pkgs/by-name/li/libeconf/package.nix b/pkgs/by-name/li/libeconf/package.nix
new file mode 100644
index 000000000000..a66a58924616
--- /dev/null
+++ b/pkgs/by-name/li/libeconf/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libeconf";
+  version = "0.8.3";
+
+  outputs = [
+    "bin"
+    "out"
+    "dev"
+    "man"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "openSUSE";
+    repo = "libeconf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZXZcXQdG3hXAMwwftrIWL5GbVdPXk+AyqdhGTnaKL1I=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postPatch = ''
+    chmod +x tests/*.sh
+    patchShebangs tests/
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Enhanced config file parser which merges config files placed in several locations into one";
+    changelog = "https://github.com/openSUSE/libeconf/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/openSUSE/libeconf";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ port22exposed ];
+    mainProgram = "econftool";
+    platforms = lib.platforms.linux;
+  };
+})
