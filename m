From: "OliMoli" <olimoli@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] localsend-cli: init at 1.18.2
Date: Sun, 13 Sep 2026 09:39:13 +0000
Message-ID: <562837.patch.5311df43737d@nixpkgs.nixlore.dev>
In-Reply-To: <562837@nixpkgs.nixlore.dev>
References: <562837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562837/commits/5311df43737db77ed45dbf1ac7a39b7a7d87d4f9
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend-cli/package.nix | 46 +++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/lo/localsend-cli/package.nix

diff --git a/pkgs/by-name/lo/localsend-cli/package.nix b/pkgs/by-name/lo/localsend-cli/package.nix
new file mode 100644
index 000000000000..341becd358c1
--- /dev/null
+++ b/pkgs/by-name/lo/localsend-cli/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cacert,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "localsend-cli";
+  version = "1.18.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "localsend";
+    repo = "localsend";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hP4whBkBQ/FEnUOjgeC+HIzrWhtbME6HGxmwwvTSSeI=";
+  };
+
+  cargoHash = "sha256-lgg+f7gLHUG4pYUAJW+nIrS8vUX4x+daupgCG8jct/Q=";
+
+  # required for tests
+  nativeBuildInputs = [ cacert ];
+
+  # skip the `server` binary
+  cargoBuildFlags = [
+    "--bin"
+    "localsend-cli"
+  ];
+
+  meta = {
+    description = "Open source cross-platform alternative to AirDrop (CLI version)";
+    homepage = "https://localsend.org/";
+    donationPage = "https://localsend.org/donate";
+    downloadPage = "https://github.com/localsend/localsend/releases";
+    changelog = "https://github.com/localsend/localsend/blob/HEAD/CHANGELOG.md";
+
+    mainProgram = "localsend-cli";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+
+    maintainers = [ lib.maintainers.olimoli ];
+  };
+})
