From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sc64deployer: init at 2.20.2
Date: Sun, 26 Oct 2025 11:11:07 +0000
Message-ID: <455786.patch.6e0b1c1b4d8b@nixpkgs.nixlore.dev>
In-Reply-To: <455786@nixpkgs.nixlore.dev>
References: <455786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455786/commits/6e0b1c1b4d8ba5c757f4667ff3345611a01d72dc
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sc64deployer/package.nix | 41 ++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/sc/sc64deployer/package.nix

diff --git a/pkgs/by-name/sc/sc64deployer/package.nix b/pkgs/by-name/sc/sc64deployer/package.nix
new file mode 100644
index 000000000000..7de9ab3430b9
--- /dev/null
+++ b/pkgs/by-name/sc/sc64deployer/package.nix
@@ -0,0 +1,41 @@
+{
+  fetchFromGitHub,
+  lib,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+  udev,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sc64deployer";
+  version = "2.20.2";
+
+  src = fetchFromGitHub {
+    owner = "Polprzewodnikowy";
+    repo = "SummerCart64";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nYnZNCE6bie+8eei3tqqkwHfbr9Pj/wMKW9KSEeSZ7k=";
+  };
+
+  cargoHash = "sha256-bE0CuAoZLx6amun+dnrgNavt0AzOS+JLz9sO+2Zf5s0=";
+  sourceRoot = "source/sw/deployer";
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux pkg-config;
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    udev
+  ];
+
+  meta = {
+    description = "SummerCart64 loader and control software";
+    homepage = "https://summercart64.dev";
+    license = lib.licenses.gpl3;
+    mainProgram = "sc64deployer";
+    maintainers = with lib.maintainers; [ nadiaholmquist ];
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+})
