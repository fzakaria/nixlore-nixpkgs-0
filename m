From: "Franta Bartik" <fb@franta.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netwatch: init at 0.11.2
Date: Thu, 16 Apr 2026 18:25:59 +0000
Message-ID: <510675.patch.48ae9698321f@nixpkgs.nixlore.dev>
In-Reply-To: <510675@nixpkgs.nixlore.dev>
References: <510675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510675/commits/48ae9698321f5c46d2709e037f917ab36fc70f5c
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netwatch/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ne/netwatch/package.nix

diff --git a/pkgs/by-name/ne/netwatch/package.nix b/pkgs/by-name/ne/netwatch/package.nix
new file mode 100644
index 000000000000..58b0f25a3117
--- /dev/null
+++ b/pkgs/by-name/ne/netwatch/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libpcap,
+  nix-update-script,
+  testers,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "netwatch";
+  version = "0.11.2";
+
+  src = fetchFromGitHub {
+    owner = "matthart1983";
+    repo = "netwatch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jh6utHPkhVPAQQV7nnUBrvbHk5Jb88xH7eLW3QL+Vts=";
+  };
+
+  cargoHash = "sha256-pwqCgJSObVbO4z4A9jkFkslqQxlGk4GYzl8sGWxWU+0=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libpcap
+  ];
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
+    description = "Real-time network diagnostics in your terminal. One command, zero config, instant visibility";
+    homepage = "https://github.com/matthart1983/netwatch";
+    changelog = "https://github.com/matthart1983/netwatch/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ frantathefranta ];
+    mainProgram = "netwatch";
+  };
+})
