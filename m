From: "Bohdan Tsap" <bohdaq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rust-web-server: init at 18.35.1
Date: Tue, 27 Oct 2026 05:57:22 +0000
Message-ID: <579545.patch.20354480fcc9@nixpkgs.nixlore.dev>
In-Reply-To: <579545@nixpkgs.nixlore.dev>
References: <579545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579545/commits/20354480fcc914cfa885e702553bb538c215060c
X-GitHub-Login: bohdaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-web-server/package.nix | 59 +++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ru/rust-web-server/package.nix

diff --git a/pkgs/by-name/ru/rust-web-server/package.nix b/pkgs/by-name/ru/rust-web-server/package.nix
new file mode 100644
index 000000000000..eebd76d54384
--- /dev/null
+++ b/pkgs/by-name/ru/rust-web-server/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  perl,
+  aws-lc,
+  pkg-config,
+  zstd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rust-web-server";
+  version = "18.35.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bohdaq";
+    repo = "rust-web-server";
+    tag = finalAttrs.version;
+    hash = "sha256-F1CvO7JQGxKcmnVqruUbBlQysT/tUW8diALW9+n6WS4=";
+  };
+
+  cargoHash = "sha256-rEOIOkYuKRxoqta28PadxvC2paSbMXt9bIgK3hMJ4QE=";
+
+  # nixpkgs' cargo hook links system libraries: aws-lc-sys (TLS) the aws-lc
+  # package (AWS_LC_SYS_USE_SYSTEM=1), zstd-sys zstd through pkg-config.
+  nativeBuildInputs = [
+    cmake
+    perl
+    pkg-config
+  ];
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
+
+  cargoBuildFlags = [
+    "--bin"
+    "rws"
+  ];
+  buildFeatures = [
+    "acme"
+    "auth"
+  ];
+
+  # The library's unit tests; the rest bind sockets or need the network.
+  cargoTestFlags = [ "--lib" ];
+
+  meta = {
+    description = "Web server and reverse proxy with automatic HTTPS, HTTP/3, load balancing and auth";
+    homepage = "https://rws8.tech";
+    changelog = "https://github.com/bohdaq/rust-web-server/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "rws";
+    maintainers = with lib.maintainers; [ bohdaq ];
+  };
+})
