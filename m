From: "N4CH72HR3R" <n4ch7@n3831.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emissary: init at 0.3.0
Date: Sun, 11 Jan 2026 18:57:13 +0000
Message-ID: <479114.patch.acf5bf6b34d8@nixpkgs.nixlore.dev>
In-Reply-To: <479114@nixpkgs.nixlore.dev>
References: <479114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479114/commits/acf5bf6b34d825b00716da77d3232d8d90290046
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emissary/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/em/emissary/package.nix

diff --git a/pkgs/by-name/em/emissary/package.nix b/pkgs/by-name/em/emissary/package.nix
new file mode 100644
index 000000000000..7b0e3bf7ca25
--- /dev/null
+++ b/pkgs/by-name/em/emissary/package.nix
@@ -0,0 +1,40 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+  pkg-config,
+  openssl,
+  fontconfig,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "emissary";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "altonen";
+    repo = "emissary";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-A3Kkod2oQdprswoEY9Z6A5r2PsHMUEwqyDB8ycSEUqQ=";
+  };
+  cargoHash = "sha256-alruzRWeLGwfiX/kj7grC7+fgu6i0/T/EJwrF/0VDtw=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    fontconfig
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    changelog = "https://github.com/altonen/emissary/releases/tag/${finalAttrs.version}";
+    description = "Rust implementation of the I2P protocol stack";
+    homepage = "https://altonen.github.io/emissary/";
+    license = lib.licenses.mit; # https://github.com/altonen/emissary/blob/master/LICENSE (found an apache2 as well but thats for https://github.com/altonen/emissary/commit/c4a1c849ebfceba892adce53f512f1f099721de2)
+    mainProgram = "emissary";
+    maintainers = [ lib.maintainers.N4CH723HR3R ];
+  };
+})
