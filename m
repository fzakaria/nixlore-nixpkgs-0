From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mmt-dpi: init at 1.7.10
Date: Tue, 11 Aug 2026 17:54:08 +0000
Message-ID: <551564.patch.1c1a702484c9@nixpkgs.nixlore.dev>
In-Reply-To: <551564@nixpkgs.nixlore.dev>
References: <551564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551564/commits/1c1a702484c9ffe0afbe8d9a3dca62026d774ea2
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmt-dpi/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/mm/mmt-dpi/package.nix

diff --git a/pkgs/by-name/mm/mmt-dpi/package.nix b/pkgs/by-name/mm/mmt-dpi/package.nix
new file mode 100644
index 000000000000..dd8cc78d03d9
--- /dev/null
+++ b/pkgs/by-name/mm/mmt-dpi/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gcc,
+  cmake,
+  git,
+  libxml2,
+  libpcap,
+  libnghttp2,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mmt-dpi";
+  version = "1.7.10";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Montimage";
+    repo = "mmt-dpi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-m+7Trr38c8jdB+24sWYJSIoVhTkVhZ6rcGazxDprUu4=";
+  };
+
+  nativeBuildInputs = [
+    gcc
+    cmake
+    git
+    libxml2
+    libpcap
+    libnghttp2
+  ];
+
+  configurePhase = ''
+    cd sdk
+    make
+  '';
+
+  meta = {
+    description = "High-performance C library for deep packet inspection (DPI), designed to extract data attributes from network packets, server logs, and structured events for real-time traffic analysis";
+    homepage = "https://github.com/Montimage/mmt-dpi";
+    changelog = "https://github.com/Montimage/mmt-dpi/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
